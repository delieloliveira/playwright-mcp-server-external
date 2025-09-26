# Etapa 1: Usar a imagem oficial como base
FROM mcr.microsoft.com/playwright/mcp

# Etapa 2: Instalar o socat (nosso proxy de rede)
# Trocamos para o usuário root para poder instalar pacotes
USER root
RUN apt-get update && apt-get install -y socat && rm -rf /var/lib/apt/lists/*
# Voltamos para o usuário padrão da imagem por segurança
USER node

# Etapa 3: Copiar nosso arquivo de configuração para dentro da imagem
COPY config.json /app/config.json

# Etapa 4: Definir o comando de inicialização
# - Inicia o proxy socat em background (&)
# - Em seguida, inicia o servidor node normalmente
CMD socat TCP-LISTEN:8931,fork TCP:127.0.0.1:8931 & node cli.js --config /app/config.json --headless --browser chromium --no-sandbox