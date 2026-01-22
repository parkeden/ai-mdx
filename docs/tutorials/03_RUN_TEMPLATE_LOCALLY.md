# 튜토리얼 03 – 템플릿을 로컬에서 실행하기

이 템플릿은 기본적으로 **코드가 비어 있는 상태**입니다. 아래 단계는
`backend/`와 `frontend/`에 구현을 추가한 뒤에 실행하세요.

## Backend
```bash
cd backend
python -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt -r requirements-dev.txt
.venv/bin/uvicorn app.main:app --reload --port 8000
```

## Frontend (새 터미널)
```bash
cd frontend
npm install
npm run dev
```

브라우저: http://localhost:5173

## Validate
(의존성 설치 후)
```bash
make validate
```
