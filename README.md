# Codex AI‑Native Starter Kit (General, KO) v3

이 저장소는 **Codex 기반 AI‑native 개발 방법론**을 실제로 따라 해보고, 내부 표준으로 검증하기 위한 **템플릿/스타터 킷**입니다.

- 도메인(기준정보 등) 없음: 어떤 서비스든 적용 가능
- 기본 가정 스택(사용자가 지정하지 않을 때만): **FastAPI + React/Vite**
- 핵심 목표: **문서(Brief/PRD/UX/ARCH/API/Plan/Test)를 repo 안에 축적**하고, Codex가 단계별로 갱신하면서 구현까지 진행

## 빠른 시작 (새 프로젝트 시작)

1) 이 repo를 **Template repository**로 지정하거나, 파일을 새 repo에 복사합니다.
2) 로컬에서:
```bash
git clone <your-new-repo>
cd <your-new-repo>
```

3) Codex로 “계획 루프”부터 시작 (권장: 문서 폴더 쓰기 허용 + 승인 켜기)
```bash
codex --sandbox workspace-write --ask-for-approval
```

4) `docs/tutorials/01_PLANNING_LOOP_COMPLEX_UI.md`를 따라 라운드별 문서 업데이트를 진행합니다.
5) `docs/tests/TEST_PLAN.md`에 최소 테스트/케이스를 먼저 고정합니다.

## 실행/검증

- 로컬 개발: `backend/`, `frontend/`에 구현을 추가한 뒤 실행
- 통합 검증: `make validate` (구현이 있을 때)

자세한 내용은:
- `AGENTS.md`
- `docs/START_HERE.md`
- `docs/PLAYBOOK.md`
- `docs/tutorials/*`
를 참고하세요.
