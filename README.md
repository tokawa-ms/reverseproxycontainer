# Reverse Proxy Container

<p align="center">
  <img alt="Docker" src="https://img.shields.io/badge/Docker-Container-2496ED?logo=docker&logoColor=white" />
  <img alt="Nginx" src="https://img.shields.io/badge/Nginx-Reverse%20Proxy-009639?logo=nginx&logoColor=white" />
  <img alt="License" src="https://img.shields.io/badge/License-MIT-black" />
</p>

> URL 環境変数で指定したバックエンドへ転送する、軽量な Nginx リバースプロキシコンテナです。

## ✨ 特徴

- ⚙️ `URL` 環境変数だけで転送先を切り替え
- 🔁 リダイレクト時に `localhost:8080` を維持
- 🧩 WebSocket ヘッダー対応
- 🛡️ ローカル向けの基本防御設定を適用済み
- 📦 `docker run` / `docker compose` の両方に対応

## 🗺️ アーキテクチャ

```mermaid
flowchart LR
    A[Browser<br />localhost:8080] --> B[Nginx Proxy<br />Container :80]
    B --> C[Backend URL<br />from URL env]
    C --> B
    B --> A
```

## 🚀 クイックスタート

### 1. ビルド

```bash
docker build -t reverseproxy .
```

### 2. 起動

```bash
docker run --rm -p 8080:80 -e URL=https://www.microsoft.com reverseproxy
```

### 3. アクセス

- `http://localhost:8080`

## 🧪 Docker Compose で起動

```bash
URL=https://www.microsoft.com docker compose -f compose.yml up --build
```

## 🔧 環境変数

| 変数名 | 必須 | 例                          | 説明                   |
| ------ | ---- | --------------------------- | ---------------------- |
| `URL`  | Yes  | `https://www.microsoft.com` | プロキシ先のベース URL |

## 🛡️ セキュリティメモ（ローカル向け）

- `X-Forwarded-For` を直接クライアント IP のみに固定
- `limit_req` による簡易レート制限
- `server_tokens off`
- `client_max_body_size 10m`
- `X-Frame-Options` / `X-Content-Type-Options` / `Referrer-Policy`

> 注: この構成はローカル検証向けです。インターネット公開時は TLS 終端や WAF を追加してください。

## 📁 ファイル構成

```text
.
|- Dockerfile
|- docker-entrypoint.sh
|- nginx.conf.template
|- compose.yml
|- LICENSE
|- Readme.md
|- Readme-en.md
```

## 📜 ライセンス

MIT License (`LICENSE`)
