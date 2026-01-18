# Brain Dashboard

Web dashboard for viewing and managing Brain entries.

## Deployment

Deployed as a Docker container on TrueNAS via Dockge.

```yaml
services:
  brain-dashboard:
    build: https://github.com/greghughespdx/brain-dashboard.git
    container_name: brain-dashboard
    ports:
      - "8085:80"
    restart: unless-stopped
```

## Access

- **LAN**: http://192.168.15.6:8085
- **External**: https://brain.greghughes.net (via Cloudflare Tunnel)

## Architecture

```
Browser → brain-dashboard (nginx) → n8n webhooks → sqlite-rest.py → brain.db
```

The dashboard is a static HTML frontend. All data operations go through n8n webhooks.
