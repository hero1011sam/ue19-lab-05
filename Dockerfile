FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN apt-get update \
 && apt-get install -y --only-upgrade libzstd1 \
 && rm -rf /var/lib/apt/lists/*
COPY app.py .
CMD ["python", "app.py"]
