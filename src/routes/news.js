const { Router } = require("express");
const ctrl = require("../controllers/newsController");

const router = Router();

router.get("/categories", ctrl.categories);
router.get("/",           ctrl.list);
router.get("/:id",        ctrl.getOne);
router.post("/",          ctrl.create);
router.put("/:id",        ctrl.update);
router.delete("/:id",     ctrl.remove);

module.exports = router;
