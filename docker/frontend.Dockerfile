# Development image of picrawler-frontend (Vite dev server). The source is mounted by
# docker-compose.yml; dependencies are installed when the container starts.
FROM node:22-alpine

WORKDIR /app
EXPOSE 5173
