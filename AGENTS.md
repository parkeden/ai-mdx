# Codex 운영 지침 (AGENTS.md)

이 파일은 Codex가 작업 시작 전에 읽는 **프로젝트 컨트롤 플레인**입니다.
목표는 “AI‑native 루프(문서→계획→테스트→구현→검증→기록)”를 **반복 가능**하게 만드는 것입니다.

## 기본 원칙

1) **Plan-first**: 코드 변경 전 `plans/PLAN.md`를 만들거나 갱신한다.
2) **Test-first**: 구현 전 `docs/tests/TEST_PLAN.md`로 최소 테스트/케이스를 고정한다.
3) **문서가 진실의 소스**: 요구/설계/결정은 `docs/`에 남기고, 코드 변경 시 문서도 갱신한다.
4) **작게, 수직 슬라이스**: 복잡한 UI/기능이라도 한 번에 다 하지 말고 “작동하는 최소 흐름”부터 만든다.
5) **검증 루프**: 가능한 한 `make validate`를 통과시킨다(또는 통과 불가 사유/대안을 기록한다).
6) **가정/미해결 질문 추적**: 모호한 부분은 `docs/PROJECT_BRIEF.md`의 Open Questions/Assumptions로 관리한다.

## 작업 모드 권장

- 계획/문서 단계: `--sandbox workspace-write --ask-for-approval`
- 구현 단계: `--full-auto` 또는 `--sandbox workspace-write` (필요 시 승인 유지)
- 자동화(CI) 단계: `codex exec` (기본 read-only sandbox)

## 계획 루프 (복잡 UI 포함) – 5 라운드

복잡한 UI/서비스를 시작할 때는 아래 순서로 문서를 **라운드별로 갱신**한다.

- Round 1 Prime: `docs/PROJECT_BRIEF.md`
- Round 2 UX/Workflow: `docs/ux/WORKFLOWS.md`, `docs/ux/SCREEN_INVENTORY.md`
- Round 3 Data/Validation/Audit: `docs/data/DOMAIN_MODEL.md`, `docs/data/VALIDATION_RULES.md`, `docs/data/AUDIT_AND_HISTORY.md`
- Round 4 API/Architecture: `docs/api/API_SPEC.md`, `docs/tech/ARCHITECTURE.md`, `docs/ux/UI_SPEC.md`
- Round 5 Plan: `plans/PLAN.md` (Sprint 0/1 + Backlog)
- Pre-implementation Test: `docs/tests/TEST_PLAN.md`

각 라운드에서:
- 결정 사항은 문서에 반영하고,
- 미해결 질문은 Brief(Open Questions)로 유지하며,
- 다음 라운드에 필요한 입력을 명시한다.

## Definition of Done (DoD)

PR/작업 완료 기준:
- 기능이 요구(또는 PLAN)의 acceptance criteria를 만족
- 관련 테스트 추가 또는 기존 테스트로 커버됨
- `make validate` 통과(또는 실패 이유/재현/해결 계획이 PR에 기록됨)
- 테스트 계획/케이스가 `docs/tests/TEST_PLAN.md`에 반영됨
- 변경된 동작이 있다면 docs 업데이트:
  - 최소: PRD/UX/API/ARCH 중 해당 문서
  - 운영 영향 있으면 runbook/ADR 추가

## 코드 변경 규칙

- 기존 패턴/컨벤션을 우선한다.
- 불필요한 리팩터링은 금지(요청 범위를 넘지 않기).
- 작은 커밋/작은 PR을 선호한다.
- 보안: 비밀키/토큰/내부 URL 등 민감정보를 코드/문서에 넣지 않는다(예시는 항상 플레이스홀더).

## 실행 명령 규약 (이 repo 기본)

### Backend
- 설치: `cd backend && python -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt -r requirements-dev.txt`
- 실행: `cd backend && .venv/bin/uvicorn app.main:app --reload --port 8000`
- 테스트: `cd backend && .venv/bin/pytest -q`
- 린트: `cd backend && .venv/bin/ruff check .`

### Frontend
- 설치: `cd frontend && npm install`
- 실행: `cd frontend && npm run dev`
- 빌드: `cd frontend && npm run build`
- 린트: `cd frontend && npm run lint` (선택)

### 통합
- `make validate` (의존성 설치 후)
