const pool = require("../config/database");

// GET /api/leadership-message  — all messages ordered oldest first
async function list(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT * FROM leadership_message ORDER BY id ASC");
    res.json(rows);
  } catch (err) {
    next(err);
  }
}

// POST /api/leadership-message  — create a new message
async function create(req, res, next) {
  try {
    const { leader_name, leader_title, avatar_url, message_title, message_content } = req.body;
    if (!leader_name || !leader_title || !message_title || !message_content) {
      return res.status(400).json({ message: "leader_name, leader_title, message_title and message_content are required" });
    }
    const [result] = await pool.query(
      "INSERT INTO leadership_message (leader_name, leader_title, avatar_url, message_title, message_content) VALUES (?, ?, ?, ?, ?)",
      [leader_name, leader_title, avatar_url || null, message_title, message_content]
    );
    const [rows] = await pool.query("SELECT * FROM leadership_message WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// PUT /api/leadership-message/:id  — update by id
async function update(req, res, next) {
  try {
    const { leader_name, leader_title, avatar_url, message_title, message_content } = req.body;
    const [existing] = await pool.query("SELECT id FROM leadership_message WHERE id = ?", [req.params.id]);
    if (!existing.length) return res.status(404).json({ message: "Not found" });
    await pool.query(
      `UPDATE leadership_message SET
        leader_name     = COALESCE(?, leader_name),
        leader_title    = COALESCE(?, leader_title),
        avatar_url      = COALESCE(?, avatar_url),
        message_title   = COALESCE(?, message_title),
        message_content = COALESCE(?, message_content)
       WHERE id = ?`,
      [leader_name, leader_title, avatar_url, message_title, message_content, req.params.id]
    );
    const [rows] = await pool.query("SELECT * FROM leadership_message WHERE id = ?", [req.params.id]);
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/leadership-message/:id
async function remove(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT id FROM leadership_message WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    await pool.query("DELETE FROM leadership_message WHERE id = ?", [req.params.id]);
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { list, create, update, remove };
