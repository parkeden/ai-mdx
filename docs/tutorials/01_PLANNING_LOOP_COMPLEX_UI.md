# 튜토리얼 01 – 복잡한 UI를 위한 계획 루프(라운드별 문서 업데이트)

목표: “원샷 계획”이 아니라 **라운드 반복**으로 계획을 구체화합니다.

## 권장 모드
```bash
codex --sandbox workspace-write --ask-for-approval
```

## 입력 템플릿(당신이 최소로 준비할 것)
- 서비스 한 문장
- 사용자 역할 1~2개
- 핵심 작업 3개
- 복잡 UI 요소 3개(예: 대형 테이블, 인라인 편집, 배치 저장, 승인, diff)

## Round 1: PROJECT_BRIEF
- 업데이트: `docs/PROJECT_BRIEF.md`
- 목표: 범위/목표/질문을 고정

## Round 2: UX 문서화
- 업데이트: `docs/ux/WORKFLOWS.md`, `docs/ux/SCREEN_INVENTORY.md`
- 목표: “화면”보다 “일의 흐름”을 먼저 확정

## Round 3: Data/Validation/Audit
- 업데이트: `docs/data/*`
- 목표: 데이터 편집 UI의 핵심 리스크를 문서로 고정

## Round 4: API/ARCH/UI_SPEC
- 업데이트: `docs/api/API_SPEC.md`, `docs/tech/ARCHITECTURE.md`, `docs/ux/UI_SPEC.md`
- 목표: 첫 수직 슬라이스를 구현 가능한 수준으로

## Round 5: PLAN
- 업데이트: `plans/PLAN.md`
- 목표: Sprint 0/1로 scope를 자르고, Backlog로 나머지를 넘기기

## 체크포인트(권장)
Round 2 / Round 4 / Round 5 끝나면 커밋하거나 PR로 묶어 “계획 산출물”을 고정하세요.

## 다음 단계
- Round 5 이후 `docs/tests/TEST_PLAN.md`로 최소 테스트를 먼저 고정한 뒤 구현을 시작하세요.
