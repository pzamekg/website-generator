# Use Python 3.11 slim image
FROM python:3.11.15

# Set working directory
WORKDIR /app

# Copy your script and requirements
COPY . /app

# Install dependencies

RUN pip install --no-cache-dir fastapi uvicorn google-generativeai


CMD ["uvicorn", "api:app", "--host", "0.0.0.0", "--port", "80"]



