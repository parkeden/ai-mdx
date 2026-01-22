# 기본 기술 스택 가정 (사용자가 별도 지정하지 않을 때)

이 문서는 “새 프로젝트 시작 시 기본값”입니다. 서비스 요구에 따라 교체 가능합니다.

## Backend (기본)
- FastAPI
- SQLAlchemy + SQLite (샘플)
- pytest, ruff

## Frontend (기본)
- React + TypeScript
- Vite
- TanStack Query

## 원칙
- 처음에는 최소한의 라이브러리로 시작하고, 병목이 관측되면 추가한다.
