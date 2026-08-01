# Week 3 — CI/CD Pipeline

## Objective
Automatically test and build the Task Tracker API on every push to
`main`, and publish a working Docker image to Docker Hub only if tests
pass.

## What Was Built
- `.github/workflows/ci-cd.yml` — GitHub Actions pipeline with two jobs
- `app/test_app.py` — automated tests covering `/`, `/health`, `/tasks`

## Pipeline Flow
1. **test job** — checks out code, installs dependencies, runs pytest
2. **build-and-push job** — only runs if `test` passes (`needs: test`);
   logs into Docker Hub using encrypted GitHub Secrets, builds the
   image from `app/Dockerfile`, pushes it to Docker Hub

## Why Tests Gate the Build
Publishing a broken image is worse than publishing nothing — anyone
pulling `latest` would get a known-broken app. Gating the build behind
passing tests prevents that.

## Secrets Used (never stored in code)
- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN` (Docker Hub access token, not password)

## How to Trigger the Pipeline
Just push to `main` — it runs automatically. View live runs under the
repo's **Actions** tab on GitHub.com.

## Troubleshooting
| Issue | Cause | Fix |
|---|---|---|
| `refusing to allow a PAT... without workflow scope` | Token missing `workflow` permission | Add `workflow` scope to the PAT in GitHub Developer Settings |
| Pipeline fails at test step | A test failed | Check the Actions log, fix locally, re-run pytest before pushing |
| Pipeline fails at Docker login | Wrong/expired Docker Hub token | Regenerate token, update `DOCKERHUB_TOKEN` secret |