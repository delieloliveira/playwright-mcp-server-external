# Etapa 1: Usar a imagem oficial como base
FROM mcr.microsoft.com/playwright/mcp

# Etapa 2: Realizar todas as operações como ROOT
USER root
# Instalar o socat (nosso proxy de rede)
RUN apt-get update && apt-get install -y socat && rm -rf /var/lib/apt/lists/*
# Criar o config.json dinamicamente DENTRO da imagem
RUN echo '{"server":{"host":"0.0.0.0","port":8931}}' > /app/config.json

# Etapa 3: Agora que a configuração está pronta, troque para o usuário sem privilégios
USER node

# Etapa 4: Definir o ENTRYPOINT, que será executado como o usuário 'node'
ENTRYPOINT ["/bin/sh", "-c", "socat TCP-LISTEN:8931,fork TCP:127.0.0.1:8931 & node cli.js --config /app/config.json --headless --browser chromium --no-sandbox"]
