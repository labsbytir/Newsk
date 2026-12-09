# Ghostpack

Self-hosted Ghost newsroom companion. Work in progress; do not deploy to production yet.

Planned modules: AVIF/AV1 media worker, Ghost media integration, GhostLive Discord
editorial workflow, key points, and reader-facing theme.

## Layout

| Path | What it is |
|---|---|
| `services/media/` | Media transcoding + Ghost media integration |
| `services/live/` | GhostLive discussion API (public + internal endpoints) |
| `services/bot/` | Discord editorial bot and Ghost publisher |
| `services/keypoints/` | Key-points extraction |
| `theme/` | Reader-facing Ghost theme assets |
| `scripts/` | Deployment helpers (e.g. `deploy_discord.py`) |
| `docs/` | Setup, deployment, limitations and the [master plan](docs/MASTER-PLAN.md) |
| `docker-compose.yml` | Local stack definition |

## Quick start

```sh
cp .env.example .env   # fill in Ghost, Discord and media settings
docker compose up --build
```

Read [`docs/MASTER-PLAN.md`](docs/MASTER-PLAN.md) before deploying anything.
