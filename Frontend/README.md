# Project Name Frontend

The dashboard is a React single-page application built with Vite. The repository-level [README](../README.md) covers the full application and local service setup.

## Requirements

- Node.js 18 or later
- npm

## Development

```powershell
npm ci
npm run dev
```

Vite serves the application on <http://localhost:5173>. API requests are proxied to local services as configured in `vite.config.js`.

## Build

```powershell
npm run build
```

The production bundle is written to `dist/`.
