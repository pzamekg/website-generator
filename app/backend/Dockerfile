
FROM python:3.11.15

WORKDIR /app
COPY . /app
RUN pip install --no-cache-dir fastapi uvicorn google-generativeai

CMD ["uvicorn", "api:app", "--host", "0.0.0.0", "--port", "80"]
