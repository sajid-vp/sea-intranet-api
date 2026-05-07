const { Router } = require("express");
const ctrl = require("../controllers/announcementsController");

const router = Router();

router.get("/",                    ctrl.list);
router.get("/:id",                 ctrl.getOne);
router.post("/",                   ctrl.create);
router.put("/:id",                 ctrl.update);
router.delete("/:id",              ctrl.remove);
router.post("/:id/acknowledge",    ctrl.acknowledge);
router.get("/acked-by/:userEmail", ctrl.ackedIds);

module.exports = router;
