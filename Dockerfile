
# syntax=docker/dockerfile:1
FROM python:3.12-slim AS base
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

# Create non-root user
RUN useradd -rm -d /home/app -u 1001 app
WORKDIR /home/app

# Install Poetry
RUN pip install --no-cache-dir poetry==1.8.3

# Copy project files
COPY pyproject.toml README.md ./
COPY app ./app

# Install deps
RUN poetry config virtualenvs.in-project true  && poetry install --only main --no-interaction --no-ansi

# Runtime image
FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
RUN useradd -rm -d /home/app -u 1001 app
WORKDIR /home/app

# Copy project (including .venv from builder)
COPY --from=base /home/app /home/app

# Expose and run
EXPOSE 8000
ENV PATH="/home/app/.venv/bin:$PATH"
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
