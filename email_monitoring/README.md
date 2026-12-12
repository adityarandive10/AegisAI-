# Email Monitoring Service

This service ingests and analyzes email messages, with supporting components for message classification, URL analysis, attachment analysis, and feedback. It is included in the repository's Docker Compose application.

## Run with Docker Compose

From the repository root, configure the local environment files as described in the [main README](../README.md), then start the application:

```powershell
docker compose up --build email-monitor postgres ollama
```

The service is exposed on port `8009`. Its API documentation is available at <http://localhost:8009/docs> when running directly, or through the configured reverse proxy in the full application.

## Configuration

Configure database, email, and model settings through environment variables. Keep credentials in an untracked local environment file or a secret manager. Inbox polling is off by default; enable it only with an account intended for development.

## Related code

- `api.py` — service API
- `src/` — analysis and integration modules
- `assets/` — module diagrams and development screenshots
- `experimental/` — earlier supporting examples and experiments
