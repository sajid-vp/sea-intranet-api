const pool = require("../config/database");

// GET /api/news
async function list(req, res, next) {
  try {
    const { category, status = "published", limit = 20, search, pinned } = req.query;
    let sql = "SELECT * FROM news";
    const params = [];
    const conditions = [];

    if (status) { conditions.push("status = ?"); params.push(status); }
    if (category) { conditions.push("category = ?"); params.push(category); }
    if (pinned !== undefined) { conditions.push("is_pinned = ?"); params.push(pinned === "1" ? 1 : 0); }
    if (search) {
      conditions.push("(title LIKE ? OR excerpt LIKE ?)");
      params.push(`%${search}%`, `%${search}%`);
    }
    if (conditions.length) sql += " WHERE " + conditions.join(" AND ");

    sql += " ORDER BY is_pinned DESC, published_at DESC LIMIT ?";
    params.push(parseInt(limit));

    const [rows] = await pool.query(sql, params);
    res.json(rows);
  } catch (err) {
    next(err);
  }
}

// GET /api/news/categories
async function categories(req, res, next) {
  try {
    const [rows] = await pool.query(
      "SELECT DISTINCT category FROM news WHERE status = 'published' ORDER BY category ASC"
    );
    res.json(rows.map((r) => r.category));
  } catch (err) {
    next(err);
  }
}

// GET /api/news/:id
async function getOne(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT * FROM news WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// POST /api/news
async function create(req, res, next) {
  try {
    const {
      title, content, excerpt, cover_image_url, author_name = "SEA Editorial Team",
      author_avatar_url, category = "General", published_at, is_pinned = false,
      status = "published",
    } = req.body;
    if (!title || !content || !published_at) {
      return res.status(400).json({ message: "title, content and published_at are required" });
    }
    const [result] = await pool.query(
      `INSERT INTO news
         (title, excerpt, content, cover_image_url, author_name, author_avatar_url,
          category, published_at, is_pinned, status)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [title, excerpt, content, cover_image_url, author_name, author_avatar_url,
       category, published_at, is_pinned ? 1 : 0, status]
    );
    const [rows] = await pool.query("SELECT * FROM news WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// PUT /api/news/:id
async function update(req, res, next) {
  try {
    const {
      title, content, excerpt, cover_image_url, author_name, author_avatar_url,
      category, published_at, is_pinned, status,
    } = req.body;
    const [result] = await pool.query(
      `UPDATE news SET
        title             = COALESCE(?, title),
        excerpt           = COALESCE(?, excerpt),
        content           = COALESCE(?, content),
        cover_image_url   = COALESCE(?, cover_image_url),
        author_name       = COALESCE(?, author_name),
        author_avatar_url = COALESCE(?, author_avatar_url),
        category          = COALESCE(?, category),
        published_at      = COALESCE(?, published_at),
        is_pinned         = COALESCE(?, is_pinned),
        status            = COALESCE(?, status)
       WHERE id = ?`,
      [title, excerpt, content, cover_image_url, author_name, author_avatar_url,
       category, published_at,
       is_pinned !== undefined ? (is_pinned ? 1 : 0) : null,
       status, req.params.id]
    );
    if (!result.affectedRows) return res.status(404).json({ message: "Not found" });
    const [rows] = await pool.query("SELECT * FROM news WHERE id = ?", [req.params.id]);
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/news/:id
async function remove(req, res, next) {
  try {
    const [result] = await pool.query("DELETE FROM news WHERE id = ?", [req.params.id]);
    if (!result.affectedRows) return res.status(404).json({ message: "Not found" });
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { list, categories, getOne, create, update, remove };
