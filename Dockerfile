FROM node:20-slim

# 安裝系統依賴
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# 全域安裝 OpenClaw
RUN npm install -g openclaw

# 建立工作目錄
WORKDIR /app

# 建立必要的目錄
RUN mkdir -p /root/.openclaw/workspace

# 暴露 gateway 預設 port
EXPOSE 3847

# 啟動命令
CMD ["openclaw", "gateway", "start", "--foreground"]
