// Copy to IT-helpdesk_backend/routes/lookup.routes.js
// Public on purpose: the registration form needs departments before login.
const express = require("express");
const router = express.Router();
const db = require("../config/db");

const q = (sql) =>
  new Promise((resolve, reject) =>
    db.query(sql, (err, rows) => (err ? reject(err) : resolve(rows)))
  );

router.get("/", async (req, res) => {
  try {
    const [priorities, categories, statuses, departments] = await Promise.all([
      q("SELECT priority_id, priority_name FROM PRIORITY ORDER BY priority_id"),
      q("SELECT category_id, category_name FROM INCIDENT_CATEGORY ORDER BY category_name"),
      q("SELECT status_id, status_name FROM INCIDENT_STATUS ORDER BY status_id"),
      q("SELECT department_id, department_name FROM DEPARTMENT ORDER BY department_name"),
    ]);
    res.json({ priorities, categories, statuses, departments });
  } catch (err) {
    console.error("Lookups error:", err);
    res.status(500).json({ message: "Failed to fetch lookups" });
  }
});

module.exports = router;
