const { Router } = require("express");
const healthRouter = require("./health");

const router = Router();

router.use("/health", healthRouter);

router.get("/", (_req, res) => {
	res.json({
		name: "ndtv-demo-node-project",
		version: "1.0.0",
		endpoints: ["/health", "/api"],
	});
});

module.exports = router;
