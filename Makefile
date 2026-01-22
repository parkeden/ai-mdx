.PHONY: help validate backend-test backend-lint frontend-build frontend-lint

help:
	@echo "Targets:"
	@echo "  make validate        - backend tests+lint + frontend build"
	@echo "  make backend-test    - run pytest (expects backend/.venv)"
	@echo "  make backend-lint    - run ruff check (expects backend/.venv)"
	@echo "  make frontend-build  - run npm build"
	@echo "  make frontend-lint   - run npm lint (optional)"

validate: backend-test backend-lint frontend-build

backend-test:
	@if [ -f backend/app/main.py ]; then \
		cd backend && .venv/bin/pytest -q; \
	else \
		echo "Skipping backend tests (no implementation yet)"; \
	fi

backend-lint:
	@if [ -f backend/app/main.py ]; then \
		cd backend && .venv/bin/ruff check .; \
	else \
		echo "Skipping backend lint (no implementation yet)"; \
	fi

frontend-build:
	@if [ -f frontend/src/main.tsx ]; then \
		cd frontend && npm run build; \
	else \
		echo "Skipping frontend build (no implementation yet)"; \
	fi

frontend-lint:
	@if [ -f frontend/src/main.tsx ]; then \
		cd frontend && npm run lint; \
	else \
		echo "Skipping frontend lint (no implementation yet)"; \
	fi
