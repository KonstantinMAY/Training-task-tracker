FROM python:3.13-slim
ENV PYTHONUNBUFFERED=1 \
    APP_ENV=development \
    SECRET_KEY=dev-fixed-secret-key-task-tracker \
    DATABASE_URL=sqlite:////data/task_tracker.db
WORKDIR /app
COPY backend/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/ ./backend/
RUN mkdir -p /data

EXPOSE 8000

CMD ["sh", "-c", "cd /app/backend && exec uvicorn app.main:app --host 0.0.0.0 --port 8000"]
