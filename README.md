# OpenClaw on Railway 🦞

Gary 的 Railway 部署實例

## 部署步驟

1. 在 Railway 建立新專案
2. 選擇「Deploy from GitHub repo」
3. 連接這個 repository
4. Railway 會自動偵測 Dockerfile 並開始建置
5. 設定環境變數（見下方）
6. 部署完成後取得網址

## 必要的環境變數

在 Railway 的「Variables」分頁新增：

```
# OpenClaw Gateway Token（自訂一個強密碼）
OPENCLAW_GATEWAY_TOKEN=your-secret-token-here

# 如果要用 Telegram Bot
TELEGRAM_BOT_TOKEN=your-telegram-bot-token
TELEGRAM_CHAT_ID=your-chat-id
```

## 連接到這個實例

部署完成後，使用 Railway 給的網址 + token 連接：

```bash
openclaw connect https://your-app.railway.app --token your-secret-token-here
```

## 持久化儲存

Railway 重啟會清空檔案系統，建議：
- 使用 Railway Volumes 掛載 `/root/.openclaw`
- 或使用外部儲存（S3、GitHub 等）備份重要資料

---

部署日期：2026-02-20
