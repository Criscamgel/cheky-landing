# Imagen de producción: build de Strapi y arranque con `strapi start`
FROM node:20-bookworm-slim

WORKDIR /srv/app

# Herramientas para compilar dependencias nativas (p. ej. better-sqlite3)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    python3 \
    && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

RUN npm run build && npm prune --omit=dev

ENV NODE_ENV=production
EXPOSE 1337

CMD ["npm", "run", "start"]
