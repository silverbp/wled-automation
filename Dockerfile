# Use official Python image
FROM python:3.13-slim

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Set working directory
WORKDIR /app

# Disable Python output buffering
ENV PYTHONUNBUFFERED=1

# Copy project files
COPY pyproject.toml .
COPY uv.lock .
COPY main.py .

# Install dependencies
RUN uv sync --frozen

# Run the application
CMD ["uv", "run", "main.py"]
