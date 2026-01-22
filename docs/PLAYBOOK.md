# AI‑Native 개발 플레이북 (Codex용)

이 플레이북은 **복잡한 UI를 포함해도** 실제로 따라갈 수 있는 “현실적인 루프”를 제공합니다.

## 전체 루프

1) Prime (Brief)
2) Plan (라운드별 문서 업데이트)
3) Test (테스트 설계/케이스 고정)
4) Implement (수직 슬라이스)
5) Validate (테스트/린트/빌드)
6) Record (결정/가정/검증 결과를 문서/PR에 기록)
7) Review (자체 리뷰 → PR)

## 중요 원칙

- 한 번에 완성하려 하지 말고, **작동하는 최소 흐름(Vertical Slice)** 을 먼저 만든다.
- 문서 구조를 분리해서 AI가 “한 문서에 모든 걸 우겨넣는 문제”를 피한다.
- Open Questions/Assumptions는 계획의 일부다(미해결을 숨기지 않는다).

## 복잡 UI에서 자주 등장하는 설계 포인트(체크리스트)

- 상태: Loading/Empty/Error/Partial failure/Permission/Conflict
- 편집: 인라인 vs 폼 / 즉시 저장 vs 배치 저장 / undo/redo 필요 여부
- 성능: 페이지네이션/가상스크롤/서버 필터링·정렬
- 검증: 프론트 즉시 검증 vs 서버 최종 검증
- 감사: 누가/언제/무엇을 바꿨나(최소 감사 로그)

## 팀 운영: “스킬 4개”로 표준화

- create-plan → implement-plan → update-docs → pr-review

스킬은 절차를 고정하고, 내용은 `plans/PLAN.md`로 가변화한다.

## 실패를 줄이는 방법

- 큰 요구는 먼저 “질문”과 “가정”으로 나눈다.
- 구현에서 막히면:
  1) 로그/에러/재현을 문서에 기록
  2) PLAN을 업데이트
  3) 작은 수정으로 재검증

자세한 튜토리얼:
- `docs/tutorials/01_PLANNING_LOOP_COMPLEX_UI.md`
- `docs/tutorials/02_VERTICAL_SLICE_BUILD.md`
