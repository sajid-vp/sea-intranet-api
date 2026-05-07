const pool = require("../config/database");

// GET /api/announcements
async function list(req, res, next) {
  try {
    const { priority, category, limit = 20, requires_acknowledgment } = req.query;
    let sql = "SELECT * FROM announcements";
    const params = [];
    const conditions = [];

    if (priority) {
      conditions.push("priority = ?");
      params.push(priority);
    }
    if (category) {
      conditions.push("category = ?");
      params.push(category);
    }
    if (requires_acknowledgment !== undefined) {
      conditions.push("requires_acknowledgment = ?");
      params.push(requires_acknowledgment === "1" || requires_acknowledgment === "true" ? 1 : 0);
    }
    if (conditions.length) sql += " WHERE " + conditions.join(" AND ");

    sql += " ORDER BY date DESC LIMIT ?";
    params.push(parseInt(limit));

    const [rows] = await pool.query(sql, params);
    res.json(rows);
  } catch (err) {
    next(err);
  }
}

// GET /api/announcements/:id
async function getOne(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT * FROM announcements WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// POST /api/announcements
async function create(req, res, next) {
  try {
    const {
      title, description, date,
      priority = "normal",
      category = "General",
      type = "Update",
      requires_acknowledgment = false,
    } = req.body;
    if (!title || !description || !date) {
      return res.status(400).json({ message: "title, description and date are required" });
    }
    const [result] = await pool.query(
      `INSERT INTO announcements
         (title, description, date, priority, category, type, requires_acknowledgment)
       VALUES (?, ?, ?, ?, ?, ?, ?)`,
      [title, description, date, priority, category, type, requires_acknowledgment ? 1 : 0]
    );
    const [rows] = await pool.query("SELECT * FROM announcements WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// PUT /api/announcements/:id
async function update(req, res, next) {
  try {
    const { title, description, date, priority, category, type, requires_acknowledgment } = req.body;
    const [result] = await pool.query(
      `UPDATE announcements SET
        title                   = COALESCE(?, title),
        description             = COALESCE(?, description),
        date                    = COALESCE(?, date),
        priority                = COALESCE(?, priority),
        category                = COALESCE(?, category),
        type                    = COALESCE(?, type),
        requires_acknowledgment = COALESCE(?, requires_acknowledgment)
       WHERE id = ?`,
      [
        title, description, date, priority, category, type,
        requires_acknowledgment !== undefined ? (requires_acknowledgment ? 1 : 0) : null,
        req.params.id,
      ]
    );
    if (!result.affectedRows) return res.status(404).json({ message: "Not found" });
    const [rows] = await pool.query("SELECT * FROM announcements WHERE id = ?", [req.params.id]);
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/announcements/:id
async function remove(req, res, next) {
  try {
    const [result] = await pool.query("DELETE FROM announcements WHERE id = ?", [req.params.id]);
    if (!result.affectedRows) return res.status(404).json({ message: "Not found" });
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

// POST /api/announcements/:id/acknowledge
async function acknowledge(req, res, next) {
  try {
    const { user_email } = req.body;
    if (!user_email) return res.status(400).json({ message: "user_email is required" });
    await pool.query(
      `INSERT IGNORE INTO announcement_acknowledgments (announcement_id, user_email)
       VALUES (?, ?)`,
      [req.params.id, user_email]
    );
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

// GET /api/announcements/acked-by/:userEmail
async function ackedIds(req, res, next) {
  try {
    const [rows] = await pool.query(
      `SELECT announcement_id FROM announcement_acknowledgments WHERE user_email = ?`,
      [req.params.userEmail]
    );
    res.json(rows.map((r) => r.announcement_id));
  } catch (err) {
    next(err);
  }
}

module.exports = { list, getOne, create, update, remove, acknowledge, ackedIds };
