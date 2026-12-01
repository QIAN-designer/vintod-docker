FROM node:26-slim
RUN apt-get update -y && apt-get install -y --no-install-recommends openssl ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY backend/package*.json ./
RUN npm install
COPY backend/ ./
RUN npx prisma generate && chown -R node:node /app
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]
