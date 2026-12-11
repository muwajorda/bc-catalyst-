FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

COPY pyproject.toml ./
COPY src ./src
COPY evals ./evals
COPY tests ./tests

RUN pip install --upgrade pip && \
    pip install -e ".[dev]" && \
    mkdir -p data/raw data/processed

CMD ["pytest", "-v"]
