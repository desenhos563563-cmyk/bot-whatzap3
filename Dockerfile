# Base Node 22 slim
FROM node:22-bullseye-slim

# 🔥 EVITA TRAVAMENTO DO DEBCONF
ENV DEBIAN_FRONTEND=noninteractive

# Instalar Chromium e dependências
RUN apt-get update && apt-get install -y \
    chromium \
    chromium-driver \
    libnss3 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxrandr2 \
    libgbm1 \
    libasound2 \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Diretório de trabalho
WORKDIR /app

# Copiar package.json
COPY package*.json ./

# 🔥 INSTALA MAIS RÁPIDO
RUN npm install --omit=dev

# Copiar o código
COPY . .

# Variáveis do Puppeteer
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true

# Persistência da sessão
VOLUME /app/session

# Rodar o bot
CMD ["node", "index.js"]
