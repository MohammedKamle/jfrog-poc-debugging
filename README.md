# ndtv-demo-node-project

A clean Node.js/Express API project with **zero npm vulnerabilities**.

## Tech Stack

| Package | Purpose |
|---------|---------|
| **express** 5 | Web framework |
| **helmet** | Security headers |
| **cors** | Cross-origin resource sharing |
| **dotenv** | Environment variable management |
| **pino** + **pino-http** | Structured JSON logging |
| **nodemon** | Dev server with auto-reload |
| **@biomejs/biome** | Linter & formatter (zero-dependency binary) |

## Getting Started

```bash
# Install dependencies
npm install

# Copy environment config
cp .env.example .env

# Start dev server (with auto-reload)
npm run dev

# Start production server
npm start
```

## Available Scripts

| Script | Description |
|--------|-------------|
| `npm start` | Run the production server |
| `npm run dev` | Run with nodemon (auto-reload) |
| `npm run lint` | Check for lint issues |
| `npm run lint:fix` | Auto-fix lint issues |
| `npm run format` | Format source files |
| `npm run audit` | Run npm security audit |

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/api` | API info and available endpoints |
| GET | `/api/health` | Health check with uptime and timestamp |

## Project Structure

```
src/
  app.js              Express app setup (middleware, routes)
  server.js           Server entry point with graceful shutdown
  config/
    index.js          Centralized configuration
    logger.js         Pino logger setup
  middleware/
    errorHandler.js   Global error handler
  routes/
    index.js          Route aggregator
    health.js         Health check endpoint
```

## Security

- **0 vulnerabilities** verified via `npm audit`
- Helmet for HTTP security headers
- CORS configured
- Structured error handling (no stack leaks in production)
- Graceful shutdown on SIGTERM/SIGINT
