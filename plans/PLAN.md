# PLAN

## Goal
- Remove the sample backend/frontend implementation and leave a clean skeleton for new projects.

## Scope (Sprint 0)
- Strip example backend APIs, models, and tests.
- Strip example frontend UI/components and API client.
- Keep minimal folder structure and placeholder files.

## Scope (Sprint 1 – first vertical slice)
- N/A (docs-first repo; implementation will be added per project).

## Out of scope / Backlog
- Rebuilding a demo app or sample vertical slice.

## Acceptance criteria
- `backend/` and `frontend/` no longer contain domain/sample logic.
- Placeholder files exist to guide where new code should live.
- Docs and Makefile reflect the docs-first/no-demo state.

## Tasks
각 태스크는 파일/테스트/검증 커맨드를 포함한다.

1) Remove sample backend code/tests and replace with placeholders
   - Files: `backend/app/*`, `backend/tests/*`, `backend/README.md`
   - Tests: N/A
   - Validate: N/A

2) Remove sample frontend code and replace with placeholders
   - Files: `frontend/src/*`, `frontend/README.md`
   - Tests: N/A
   - Validate: N/A

3) Update tooling/docs for docs-first skeleton
   - Files: `Makefile`, `README.md`, `docs/*` (as needed)
   - Tests: N/A
   - Validate: N/A

## Risks / Rollback
- Risk: users expect runnable demo; mitigate via README notice.
- Rollback: restore removed files from git history.

## Validation commands
- N/A (no runnable sample after removal)
