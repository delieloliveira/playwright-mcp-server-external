# Etapa 1: Usar a imagem oficial como base
FROM mcr.microsoft.com/playwright/mcp

# Etapa 2: Instalar o socat (nosso proxy de rede)
USER root
RUN apt-get update && apt-get install -y socat && rm -rf /var/lib/apt/lists/*
USER node

# Etapa 3: Criar o config.json dinamicamente DENTRO da imagem
RUN echo '{"server":{"host":"0.0.0.0","port":8931}}' > /app/config.json

# Etapa 4: Definir o ENTRYPOINT para substituir o padrão da imagem base
ENTRYPOINT ["/bin/sh", "-c", "socat TCP-LISTEN:8931,fork TCP:127.0.0.1:8931 & node cli.js --config /app/config.json --headless --browser chromium --no-sandbox"]
