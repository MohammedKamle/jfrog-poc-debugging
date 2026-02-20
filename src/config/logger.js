const pino = require("pino");
const config = require("./index");

const logger = pino({
	level: config.env === "production" ? "info" : "debug",
	transport:
		config.env !== "production"
			? { target: "pino/file", options: { destination: 1 } }
			: undefined,
});

module.exports = logger;
