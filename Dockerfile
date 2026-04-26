FROM python:3.12-alpine

WORKDIR /app

# Copy static website files
COPY . /app

# Render usually injects PORT at runtime; fallback keeps local runs simple
ENV PORT=10000
EXPOSE 10000

CMD ["sh", "-c", "python -m http.server ${PORT} --directory /app"]
