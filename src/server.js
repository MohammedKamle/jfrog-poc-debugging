const app = require("./app");
const config = require("./config");
const logger = require("./config/logger");

const server = app.listen(config.port, () => {
	logger.info(`Server running on port ${config.port} [${config.env}]`);
});

function gracefulShutdown(signal) {
	logger.info(`${signal} received — shutting down`);
	server.close(() => {
		logger.info("Server closed");
		process.exit(0);
	});
}

process.on("SIGTERM", () => gracefulShutdown("SIGTERM"));
process.on("SIGINT", () => gracefulShutdown("SIGINT"));
