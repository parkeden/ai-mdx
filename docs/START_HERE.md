# START HERE (Codex로 새 프로젝트 시작)

이 문서는 **새 서비스/기능을 AI‑native로 시작**할 때의 표준 절차를 제공합니다.

핵심: “한 번에 완벽한 계획”이 아니라, **라운드별 문서 업데이트(계획 루프)** 로 복잡도를 낮춥니다.

## 준비물

- `AGENTS.md`가 repo 루트에 있어야 함
- `docs/`와 `plans/` 폴더가 존재해야 함
- Codex CLI 설치 및 로그인

## 권장 실행 모드

계획/문서 단계는 문서 갱신이 목적이므로 다음 조합을 권장합니다.

```bash
codex --sandbox workspace-write --ask-for-approval
```

## 계획 루프 (Round 1~5)

### Round 1: Prime (문제정의/범위 고정)
- 업데이트 파일: `docs/PROJECT_BRIEF.md`
- 입력(최소): 목표 한 문장, 사용자 1~2, 핵심 작업 3, Non-goals 1~2
- 출력: Goals/Non-goals/Users/Core flows/Open Questions/Assumptions

### Round 2: UX/Workflow
- 업데이트 파일: `docs/ux/WORKFLOWS.md`, `docs/ux/SCREEN_INVENTORY.md`
- 출력: 핵심 워크플로우/예외 흐름/화면 목록/상태(Loading/Empty/Error/Permission)

### Round 3: Data/Validation/Audit
- 업데이트 파일: `docs/data/*`
- 출력: 필드/제약/검증 규칙/감사 로그 최소 요구

### Round 4: API/Architecture/UI Spec
- 업데이트 파일: `docs/api/API_SPEC.md`, `docs/tech/ARCHITECTURE.md`, `docs/ux/UI_SPEC.md`
- 출력: 첫 수직 슬라이스 구현 가능한 수준의 API+아키텍처

### Round 5: Plan
- 업데이트 파일: `plans/PLAN.md`
- 출력: Sprint 0/1 + Backlog(나중에 할 것)

## Pre-implementation: Test Design
- 업데이트 파일: `docs/tests/TEST_PLAN.md`
- 출력: rule/api/e2e/perf/test data의 최소 케이스
- 원칙: 테스트(또는 테스트 문서) 먼저, 구현은 그 다음

## Round별 프롬프트 모음

- `docs/prompts/ROUND_PROMPTS.md`에 복붙용 프롬프트가 있습니다.
- 라운드별로 “문서 업데이트”를 강제하고, Open Questions/Assumptions 추적을 포함합니다.

## 구현 시작

Round 5까지 완료되면:
- `codex --full-auto`
- `$ai-native-implement-plan`
로 구현을 시작합니다.

구현 전에 테스트 계획과 최소 테스트를 먼저 추가합니다.
검증은 `make validate`를 목표로 합니다.
