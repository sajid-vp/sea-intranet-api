const { Router } = require("express");
const ctrl = require("../controllers/socialFeedController");

const router = Router();

router.get("/",                         ctrl.list);
router.post("/",                        ctrl.create);
router.delete("/:id",                   ctrl.remove);
router.post("/:id/react",              ctrl.react);
router.get("/:id/comments",            ctrl.getComments);
router.post("/:id/comments",           ctrl.addComment);
router.delete("/:id/comments/:commentId", ctrl.deleteComment);

module.exports = router;
