const dotenv = require("dotenv");

dotenv.config();

const config = {
	port: Number.parseInt(process.env.PORT, 10) || 3000,
	env: process.env.NODE_ENV || "development",
};

module.exports = config;
