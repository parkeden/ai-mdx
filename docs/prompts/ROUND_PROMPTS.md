# Round prompts (Planning loop) – copy/paste

> 사용 전: `AGENTS.md`, `docs/START_HERE.md`, `docs/PLAYBOOK.md`를 먼저 읽게 하세요.

## Round 1 – Prime (PROJECT_BRIEF)
"Read AGENTS.md and docs/START_HERE.md. Update docs/PROJECT_BRIEF.md based on the service idea below.
- Keep assumptions explicit in Assumptions.
- Put unknowns into Open Questions (max 10).
- Summarize next decisions for Round 2.
Service idea:
<PASTE HERE>"

## Round 2 – UX/Workflow
"Using docs/PROJECT_BRIEF.md, update docs/ux/WORKFLOWS.md and docs/ux/SCREEN_INVENTORY.md.
For each workflow include inputs, system response, failures/recovery, and states (Loading/Empty/Error/Permission)."

## Round 3 – Data/Validation/Audit
"Using docs/ux/*, update docs/data/DOMAIN_MODEL.md, VALIDATION_RULES.md, and AUDIT_AND_HISTORY.md.
Separate frontend fast feedback vs backend source-of-truth validation."

## Round 4 – API/Architecture/UI Spec
"Using docs/*, update docs/api/API_SPEC.md, docs/tech/ARCHITECTURE.md, and docs/ux/UI_SPEC.md.
Define ONLY the first vertical slice implementation details; put the rest in Later/Backlog sections."

## Round 5 – Plan
"Create/update plans/PLAN.md. Split into Sprint 0 and Sprint 1 (first vertical slice).
Each task must include acceptance criteria, files, tests, and validation commands. Keep scope small."
