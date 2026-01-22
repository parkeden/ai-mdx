# 튜토리얼 00 – 새 프로젝트를 Codex로 시작하기

이 튜토리얼은 “아이디어 → 문서 → 계획 → 테스트 → 구현 → 검증”을 최소 1회 완주하는 데 목적이 있습니다.

## 1) 계획 루프 실행
`docs/START_HERE.md`를 보고 Round 1~5를 진행합니다.

## 2) 테스트 설계
`docs/tests/TEST_PLAN.md`에 최소 테스트/케이스를 먼저 작성합니다.

## 3) 구현 시작
```bash
codex --full-auto
```
그리고:
- `$ai-native-implement-plan`

## 4) 검증
- `make validate`를 실행하고 실패 시 로그를 Codex에 붙여 수정 루프를 닫습니다.

## 5) 문서 업데이트
- `$ai-native-update-docs`

## 6) 자체 리뷰
- `$ai-native-pr-review`
