# Etapa 1: Compilar el frontend Angular
FROM node:22-slim AS frontend-builder
WORKDIR /frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ ./
RUN npm run build

# Etapa 2: Backend Node.js + Frontend estático
FROM node:26-slim
LABEL maintainer="Alumno 2º DAW" \
      version="1.0.0" \
      description="Aplicación Vintod (Backend + Frontend Angular)"
RUN apt-get update -y && apt-get install -y --no-install-recommends openssl ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY backend/package*.json ./
RUN npm install
COPY backend/ ./
COPY --from=frontend-builder /frontend/dist/vintod-frontend/browser ./public
RUN npx prisma generate && chown -R node:node /app
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]
