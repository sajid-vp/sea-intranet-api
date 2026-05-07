const pool = require("../config/database");

// GET /api/social-feed
async function list(req, res, next) {
  try {
    const { type, limit = 30, offset = 0, user_email } = req.query;

    let where = "";
    const params = [];
    if (type) {
      where = "WHERE p.type = ?";
      params.push(type);
    }

    const sql = `
      SELECT
        p.*,
        COALESCE(SUM(CASE WHEN r.reaction_type = 'like'      THEN 1 ELSE 0 END), 0) AS likes,
        COALESCE(SUM(CASE WHEN r.reaction_type = 'heart'     THEN 1 ELSE 0 END), 0) AS hearts,
        COALESCE(SUM(CASE WHEN r.reaction_type = 'celebrate' THEN 1 ELSE 0 END), 0) AS celebrates,
        COUNT(DISTINCT c.id) AS comment_count
      FROM social_posts p
      LEFT JOIN post_reactions r ON r.post_id = p.id
      LEFT JOIN post_comments  c ON c.post_id = p.id
      ${where}
      GROUP BY p.id
      ORDER BY p.created_at DESC
      LIMIT ? OFFSET ?
    `;
    params.push(parseInt(limit), parseInt(offset));

    const [posts] = await pool.query(sql, params);

    // Attach the requesting user's own reactions per post
    if (user_email && posts.length) {
      const ids = posts.map((p) => p.id);
      const [myReactions] = await pool.query(
        "SELECT post_id, reaction_type FROM post_reactions WHERE user_email = ? AND post_id IN (?)",
        [user_email, ids]
      );
      const map = {};
      myReactions.forEach(({ post_id, reaction_type }) => {
        (map[post_id] = map[post_id] || []).push(reaction_type);
      });
      posts.forEach((p) => { p.user_reactions = map[p.id] || []; });
    } else {
      posts.forEach((p) => { p.user_reactions = []; });
    }

    res.json(posts);
  } catch (err) {
    next(err);
  }
}

// GET /api/social-feed/:id/comments
async function getComments(req, res, next) {
  try {
    const [rows] = await pool.query(
      "SELECT * FROM post_comments WHERE post_id = ? ORDER BY created_at ASC",
      [req.params.id]
    );
    res.json(rows);
  } catch (err) {
    next(err);
  }
}

// POST /api/social-feed
async function create(req, res, next) {
  try {
    const {
      author_email, author_name, author_department, author_avatar_url,
      content, image_url, video_url, type = "post",
      kudos_recipient_email, kudos_recipient_name,
      kudos_recipient_department, kudos_recipient_avatar_url,
    } = req.body;

    if (!author_email || !author_name || !content) {
      return res.status(400).json({ message: "author_email, author_name and content are required" });
    }
    if (!["post", "kudos"].includes(type)) {
      return res.status(400).json({ message: "type must be post or kudos" });
    }

    const [result] = await pool.query(
      `INSERT INTO social_posts
         (author_email, author_name, author_department, author_avatar_url,
          content, image_url, video_url, type,
          kudos_recipient_email, kudos_recipient_name,
          kudos_recipient_department, kudos_recipient_avatar_url)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        author_email, author_name, author_department || null, author_avatar_url || null,
        content, image_url || null, video_url || null, type,
        kudos_recipient_email || null, kudos_recipient_name || null,
        kudos_recipient_department || null, kudos_recipient_avatar_url || null,
      ]
    );

    const [rows] = await pool.query("SELECT * FROM social_posts WHERE id = ?", [result.insertId]);
    const post = rows[0];
    post.likes = 0;
    post.hearts = 0;
    post.celebrates = 0;
    post.comment_count = 0;
    post.user_reactions = [];
    res.status(201).json(post);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/social-feed/:id
async function remove(req, res, next) {
  try {
    const { user_email } = req.query;
    const [rows] = await pool.query("SELECT * FROM social_posts WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    if (user_email && rows[0].author_email !== user_email) {
      return res.status(403).json({ message: "Forbidden" });
    }
    await pool.query("DELETE FROM social_posts WHERE id = ?", [req.params.id]);
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

// POST /api/social-feed/:id/react
async function react(req, res, next) {
  try {
    const { user_email, reaction_type } = req.body;
    const postId = req.params.id;

    if (!user_email || !reaction_type) {
      return res.status(400).json({ message: "user_email and reaction_type are required" });
    }
    if (!["like", "heart", "celebrate"].includes(reaction_type)) {
      return res.status(400).json({ message: "reaction_type must be like, heart or celebrate" });
    }

    const [existing] = await pool.query(
      "SELECT id FROM post_reactions WHERE post_id = ? AND user_email = ? AND reaction_type = ?",
      [postId, user_email, reaction_type]
    );

    if (existing.length) {
      await pool.query(
        "DELETE FROM post_reactions WHERE post_id = ? AND user_email = ? AND reaction_type = ?",
        [postId, user_email, reaction_type]
      );
      res.json({ action: "removed", reaction_type });
    } else {
      await pool.query(
        "INSERT INTO post_reactions (post_id, user_email, reaction_type) VALUES (?, ?, ?)",
        [postId, user_email, reaction_type]
      );
      res.json({ action: "added", reaction_type });
    }
  } catch (err) {
    next(err);
  }
}

// POST /api/social-feed/:id/comments
async function addComment(req, res, next) {
  try {
    const { author_email, author_name, author_avatar_url, content } = req.body;

    if (!author_email || !author_name || !content) {
      return res.status(400).json({ message: "author_email, author_name and content are required" });
    }

    const [result] = await pool.query(
      "INSERT INTO post_comments (post_id, author_email, author_name, author_avatar_url, content) VALUES (?, ?, ?, ?, ?)",
      [req.params.id, author_email, author_name, author_avatar_url || null, content]
    );
    const [rows] = await pool.query("SELECT * FROM post_comments WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/social-feed/:id/comments/:commentId
async function deleteComment(req, res, next) {
  try {
    const { user_email } = req.query;
    const [rows] = await pool.query("SELECT * FROM post_comments WHERE id = ?", [req.params.commentId]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    if (user_email && rows[0].author_email !== user_email) {
      return res.status(403).json({ message: "Forbidden" });
    }
    await pool.query("DELETE FROM post_comments WHERE id = ?", [req.params.commentId]);
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { list, getComments, create, remove, react, addComment, deleteComment };
