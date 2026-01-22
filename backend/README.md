# Backend (FastAPI skeleton)

This folder is intentionally empty. Add your app code under `backend/app/`.

## Setup (when implementation starts)
```bash
cd backend
python -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt -r requirements-dev.txt
```

## Run/Test/Lint
- Add `app/main.py`, then run uvicorn/pytest/ruff as needed.

## Lint
```bash
.venv/bin/ruff check .
```
