const logger = require("../config/logger");

function errorHandler(err, _req, res, _next) {
	logger.error({ err }, "Unhandled error");

	const status = err.status || 500;
	const message =
		process.env.NODE_ENV === "production"
			? "Internal Server Error"
			: err.message;

	res.status(status).json({ error: message });
}

module.exports = errorHandler;
