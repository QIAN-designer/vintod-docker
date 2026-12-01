FROM node:26-slim
LABEL maintainer="Alumno 2º DAW" \
      version="1.0.0" \
      description="Backend de la aplicación Vintod"
RUN apt-get update -y && apt-get install -y --no-install-recommends openssl ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY backend/package*.json ./
RUN npm install
COPY backend/ ./
RUN npx prisma generate && chown -R node:node /app
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]
