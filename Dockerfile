# Dockerfile for backend + streamlit (development)
FROM python:3.11-slim
WORKDIR /app
COPY . /app
RUN pip install --no-cache-dir -r requirements.txt
EXPOSE 8501 8000
CMD ["bash","-lc","uvicorn backend.main:app --host 0.0.0.0 --port 8000 & streamlit run streamlit_socratic_tutor.py --server.port 8501 --server.address 0.0.0.0"]
