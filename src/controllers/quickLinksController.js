const pool = require("../config/database");

// GET /api/quick-links
async function list(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT * FROM quick_links ORDER BY order_index ASC");
    res.json(rows);
  } catch (err) {
    next(err);
  }
}

// GET /api/quick-links/:id
async function getOne(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT * FROM quick_links WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ message: "Not found" });
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// POST /api/quick-links
async function create(req, res, next) {
  try {
    const { title, description, icon_name = "Link", href, color, external = true, order_index } = req.body;
    if (!title || !href) {
      return res.status(400).json({ message: "title and href are required" });
    }

    // Auto-assign order_index if not provided
    let orderIdx = order_index;
    if (orderIdx === undefined) {
      const [[{ max }]] = await pool.query("SELECT MAX(order_index) AS max FROM quick_links");
      orderIdx = (max || 0) + 1;
    }

    const [result] = await pool.query(
      "INSERT INTO quick_links (title, description, icon_name, href, color, external, order_index) VALUES (?, ?, ?, ?, ?, ?, ?)",
      [title, description, icon_name, href, color || "from-primary to-[hsl(var(--light-blue))]", external, orderIdx]
    );
    const [rows] = await pool.query("SELECT * FROM quick_links WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// PUT /api/quick-links/:id
async function update(req, res, next) {
  try {
    const { title, description, icon_name, href, color, external, order_index } = req.body;
    const [result] = await pool.query(
      `UPDATE quick_links SET
        title       = COALESCE(?, title),
        description = COALESCE(?, description),
        icon_name   = COALESCE(?, icon_name),
        href        = COALESCE(?, href),
        color       = COALESCE(?, color),
        external    = COALESCE(?, external),
        order_index = COALESCE(?, order_index)
       WHERE id = ?`,
      [title, description, icon_name, href, color, external, order_index, req.params.id]
    );
    if (!result.affectedRows) return res.status(404).json({ message: "Not found" });
    const [rows] = await pool.query("SELECT * FROM quick_links WHERE id = ?", [req.params.id]);
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
}

// DELETE /api/quick-links/:id
async function remove(req, res, next) {
  try {
    const [result] = await pool.query("DELETE FROM quick_links WHERE id = ?", [req.params.id]);
    if (!result.affectedRows) return res.status(404).json({ message: "Not found" });
    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { list, getOne, create, update, remove };
