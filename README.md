
# FastAPI + Poetry + GitHub Actions Starter

## Run locally

```bash
# Install Poetry if needed
pipx install poetry  # or: pip install --user poetry

# Install deps (creates .venv/ in the project)
poetry install

# Run the app
poetry run uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
# Visit http://localhost:8000/health and http://localhost:8000/docs
```

## Tests

```bash
poetry run pytest -q
```

## GitHub Actions CI

This repo includes a workflow that:
1) Sets up Python
2) Installs Poetry with caching
3) Runs tests
4) Builds the package

Enable it by pushing this repo to GitHub.

## Optional: Docker (local)

```bash
docker build -t fastapi-poetry-actions-starter:local .
docker run -p 8000:8000 fastapi-poetry-actions-starter:local
```

# Just for testing github actions, I have added this line.