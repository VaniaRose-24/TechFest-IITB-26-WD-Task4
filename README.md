# Techfest IIT Bombay 2026 — Cosmic Chrome Landing Page

A polished static-first Techfest 2026 landing page with a small optional Node backend for demo registrations.

## Run locally
Requires Node.js 18+.

```bash
npm start
```
Then open http://localhost:3000

## Demo registration backend
- `POST /api/register` stores registrations in `data/registrations.json`.
- `GET /api/registrations` returns the demo registration list.
- If the backend is unavailable, the frontend falls back to browser localStorage.

This is intentionally a **demo backend**, not a production registration/authentication system. Add a real database, validation, rate limiting, email verification and secure authentication before using it with real users.

## GitHub Pages
GitHub Pages can host the static frontend, but it cannot run `server.js`. For a GitHub-only submission, the site still works as a visual/demo site and falls back to localStorage for the registration form. For real registration storage, deploy the backend separately and point the frontend API call to that backend.
