# 튜토리얼 02 – 수직 슬라이스(Vertical Slice)로 구현하기

목표: “작동하는 최소 흐름”을 먼저 만들고, 이후에 복잡도를 추가합니다.

## 추천 첫 슬라이스 예시
- Backend: 리스트 조회 + 단일 수정 저장
- Frontend: 리스트 화면 + 인라인 수정 + 저장 + 에러 표시
- Validate: backend tests + lint + frontend build

## 구현 전 테스트 고정
- `docs/tests/TEST_PLAN.md`에 최소 케이스를 먼저 작성
- 가능한 경우, 실패하는 테스트를 먼저 추가

## Codex 실행
```bash
codex --full-auto
```
그리고:
- `$ai-native-implement-plan`

## 실패 시 루프 닫기
- 테스트/빌드 로그를 붙여서 수정 → 재실행 반복
- 필요한 경우 `plans/PLAN.md`를 업데이트하고 범위를 더 줄이기
