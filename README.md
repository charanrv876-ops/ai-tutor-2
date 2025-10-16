# AI-Powered Socratic Dialogue Tutor

This repository contains a Streamlit front-end and a FastAPI backend that together implement an AI-powered Socratic dialogue tutor.

## Structure
- `streamlit_socratic_tutor.py` — Streamlit frontend app
- `backend/` — FastAPI backend
  - `main.py` — FastAPI app routes
  - `llm_client.py` — LLM integration + heuristics
  - `models.py` — Pydantic models

## Setup
1. Copy `.env.example` to `.env` and fill in `OPENAI_API_KEY` (do NOT commit secrets to Git).
2. Install dependencies:
```bash
pip install -r requirements.txt
```
3. Run backend:
```bash
uvicorn backend.main:app --reload
```
4. Run frontend:
```bash
streamlit run streamlit_socratic_tutor.py
```

The Streamlit app will attempt to call `http://localhost:8000/api/generate_question`. If the backend is not available, it falls back to a local heuristic.

## API Keys
- Do not commit your real API keys. Put them in a `.env` file or environment variables:
```
OPENAI_API_KEY=your_key_here
```

## Docker
Build and run (development):
```bash
docker build -t socratic-tutor .
docker run -p 8000:8000 -p 8501:8501 --env-file .env socratic-tutor
```
