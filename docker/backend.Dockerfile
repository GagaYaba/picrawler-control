# Development image of picrawler-backend. The source is mounted by docker-compose.yml,
# so only the dependencies are installed here.
FROM python:3.12-slim

WORKDIR /app
COPY pyproject.toml README.md ./
COPY src ./src
RUN pip install --no-cache-dir .

EXPOSE 8000
