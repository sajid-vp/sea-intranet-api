const pool = require("../config/database");

// GET /api/service-catalog
async function list(req, res, next) {
  try {
    const { type, category, status, search } = req.query;
    let sql = "SELECT * FROM service_catalog";
    const params = [];
    const conditions = [];

    if (type)     { conditions.push("catalog_type = ?"); params.push(type); }
    if (category) { conditions.push("category = ?"); params.push(category); }
    if (status)   { conditions.push("status = ?"); params.push(status); }
    if (search) {
      conditions.push("(service_name LIKE ? OR description LIKE ? OR service_code LIKE ?)");
      params.push(`%${search}%`, `%${search}%`, `%${search}%`);
    }
    if (conditions.length) sql += " WHERE " + conditions.join(" AND ");
    sql += " ORDER BY sort_order ASC, service_code ASC";

    const [rows] = await pool.query(sql, params);
    res.json(rows);
  } catch (err) { next(err); }
}

// GET /api/service-catalog/categories?type=IT
async function categories(req, res, next) {
  try {
    const { type } = req.query;
    let sql = "SELECT DISTINCT category FROM service_catalog WHERE status != 'Retired'";
    const params = [];
    if (type) { sql += " AND catalog_type = ?"; params.push(type); }
    sql += " ORDER BY category ASC";
    const [rows] = await pool.query(sql, params);
    res.json(rows.map(r => r.category));
  } catch (err) { next(err); }
}

// GET /api/service-catalog/:id
async function getOne(req, res, next) {
  try {
    const [rows] = await pool.query("SELECT * FROM service_catalog WHERE id = ?", [req.params.id]);
    if (!rows.length) return res.status(404).json({ error: "Not found" });
    res.json(rows[0]);
  } catch (err) { next(err); }
}

// POST /api/service-catalog
async function create(req, res, next) {
  try {
    const fields = [
      "service_code","catalog_type","category","service_name","description","business_purpose",
      "service_offering_name","service_offering","service_offering_description","service_type",
      "service_owner","status","target_audience","pre_requisites","key_features",
      "support_hours","escalation_path","response_time","resolution_time","sort_order"
    ];
    const values = fields.map(f => req.body[f] ?? null);
    const placeholders = fields.map(() => "?").join(", ");
    const [result] = await pool.query(
      `INSERT INTO service_catalog (${fields.join(", ")}) VALUES (${placeholders})`,
      values
    );
    const [rows] = await pool.query("SELECT * FROM service_catalog WHERE id = ?", [result.insertId]);
    res.status(201).json(rows[0]);
  } catch (err) { next(err); }
}

// PUT /api/service-catalog/:id
async function update(req, res, next) {
  try {
    const fields = [
      "service_code","catalog_type","category","service_name","description","business_purpose",
      "service_offering_name","service_offering","service_offering_description","service_type",
      "service_owner","status","target_audience","pre_requisites","key_features",
      "support_hours","escalation_path","response_time","resolution_time","sort_order"
    ];
    const setClauses = fields.map(f => `${f} = COALESCE(?, ${f})`).join(", ");
    const values = [...fields.map(f => req.body[f] ?? null), req.params.id];
    await pool.query(`UPDATE service_catalog SET ${setClauses} WHERE id = ?`, values);
    const [rows] = await pool.query("SELECT * FROM service_catalog WHERE id = ?", [req.params.id]);
    res.json(rows[0]);
  } catch (err) { next(err); }
}

// DELETE /api/service-catalog/:id
async function remove(req, res, next) {
  try {
    await pool.query("DELETE FROM service_catalog WHERE id = ?", [req.params.id]);
    res.status(204).end();
  } catch (err) { next(err); }
}

module.exports = { list, categories, getOne, create, update, remove };
