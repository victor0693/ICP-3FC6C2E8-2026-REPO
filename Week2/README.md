# Week 2 — Dockerize the Task Tracker API

## Objective
Package the Flask Task Tracker API into a Docker container using a
multi-stage build, so it runs consistently regardless of the host machine.

## What Was Built
- `app/Dockerfile` — multi-stage build (builder stage installs
  dependencies, final stage is a lean runtime image)
- `app/.dockerignore` — excludes venv, cache files, and git metadata
  from the image
- A `HEALTHCHECK` instruction that polls `/health` every 30s, so Docker
  (and later Kubernetes) can detect if the app is unresponsive

## How to Build the Image
```bash
cd app
docker build -t task-tracker-api:v1 .
```

## How to Run the Container
```bash
docker run -d -p 5000:5000 --name task-tracker task-tracker-api:v1
```

## How to Verify It's Working
```bash
curl http://localhost:5000/health
docker ps    # STATUS column should show "(healthy)" after ~30s
```

## How to Stop / Remove the Container
```bash
docker stop task-tracker
docker rm task-tracker
```

## Why Multi-Stage Build
The build stage installs Python packages, which requires extra build
tools and cache files we don't want in the final image. The second
stage copies over only the installed packages and app code, resulting
in a smaller, cleaner, more secure production image.

## Troubleshooting
| Issue | Cause | Fix |
|---|---|---|
| `curl: connection refused` | Container not running | Run `docker ps`, check `docker logs task-tracker` |
| Build fails on pip install | `requirements.txt` missing/typo | Confirm file exists in `app/` |
| Health check never turns "healthy" | App crashed on startup | Run `docker logs task-tracker` to see the error |