const pool = require("../config/database");

// GET /api/spotlight
async function list(req, res, next) {
  try {
    const { active_only = "true" } = req.query;
    const whereClause = active_only === "false" ? "" : "WHERE is_active = TRUE";
    const [rows] = await pool.query(
      `SELECT * FROM employee_spotlights ${whereClause} ORDER BY order_index ASC, id ASC`
    );
    res.json(rows);
  } catch (err) {
    next(err);
  }
}

// POST /api/spotlight
async function create(req, res, next) {
  try {
    const {
      employee_name, employee_title, employee_dept, employee_email,
      avatar_url, achievement, quote, spotlight_month, order_index,
    } = req.body;

    if (!employee_name || !employee_title || !achievement) {
      return res.status(400).json({ message: "employee_name, employee_title and achievement are required" });
    }

    const [result] = await pool.query(
      `INSERT INTO employee_spotlights
         (employee_name, employee_title, employee_dept, employee_email, avatar_url,
          achievement, quote, spotlight_month, order_index)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        employee_name, employee_title, employee_dept || null, employee_email || null,
        avatar_url || null, achievement, quote || null, spotlight_month || null,
        order_index ?? 0,
      ]
    );
    const [rows] = await pool.query("SELECT * FROM employee_spotlights WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// PUT /api/spotlight/:id
async function update(req, res, next) {
  try {
    const {
      employee_name, employee_title, employee_dept, employee_email,
      avatar_url, achievement, quote, is_active, spotlight_month, order_index,
    } = req.body;

    const [existing] = await pool.query("SELECT id FROM employee_spotlights WHERE id = ?", [req.params.id]);
    if (!existing.length) return res.status(404).json({ message: "Not found" });

    await pool.query(
      `UPDATE employee_spotlights SET
        employee_name   = COALESCE(?, employee_name),
        employee_title  = COALESCE(?, employee_title),
        employee_dept   = COALESCE(?, employee_dept),
        employee_email  = COALESCE(?, employee_email),
        avatar_url      = COALESCE(?, avatar_url),
        achievement     = COALESCE(?, achievement),
        quote           = COALESCE(?, quote),
        is_active       = COALESCE(?, is_active),
        spotlight_month = COALESCE(?, spotlight_month),
        order_index     = COALESCE(?, order_index)
       WHERE id = ?`,
      [
        employee_name, employee_title, employee_dept, employee_email,
        avatar_url, achievement, quote,
        is_active !== undefined ? is_active : null,
        spotlight_month, order_index !== undefined ? order_index : null,
        req.params.id,
      ]
    );
    const [rows] = await pool.query("SELECT * FROM employee_spotlights WHERE id = ?", [req.params.id]);
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/spotlight/:id
async function remove(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT id FROM employee_spotlights WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    await pool.query("DELETE FROM employee_spotlights WHERE id = ?", [req.params.id]);
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { list, create, update, remove };
