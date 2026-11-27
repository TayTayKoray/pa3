FROM python:3.14-slim

WORKDIR /app

COPY app/logsum.py /app/logsum.py

RUN useradd -m appuser && mkdir -p /out && chown -R appuser:appuser /app /out

USER appuser

ENTRYPOINT ["python", "/app/logsum.py"]
