# Reverse Proxy Container

<p align="center">
  <img alt="Docker" src="https://img.shields.io/badge/Docker-Container-2496ED?logo=docker&logoColor=white" />
  <img alt="Nginx" src="https://img.shields.io/badge/Nginx-Reverse%20Proxy-009639?logo=nginx&logoColor=white" />
  <img alt="License" src="https://img.shields.io/badge/License-MIT-black" />
</p>

> A lightweight Nginx reverse proxy container that forwards traffic to the backend specified by the `URL` environment variable.

## ✨ Highlights

- ⚙️ Switch backend only with the `URL` env var
- 🔁 Keeps `localhost:8080` on redirect responses
- 🧩 WebSocket-ready headers
- 🛡️ Basic local-security hardening included
- 📦 Works with both `docker run` and `docker compose`

## 🗺️ Architecture

```mermaid
flowchart LR
    A[Browser<br />localhost:8080] --> B[Nginx Proxy<br />Container :80]
    B --> C[Backend URL<br />from URL env]
    C --> B
    B --> A
```

## 🚀 Quick Start

### 1. Build

```bash
docker build -t reverseproxy .
```

### 2. Run

```bash
docker run --rm -p 8080:80 -e URL=https://www.microsoft.com reverseproxy
```

### 3. Open

- `http://localhost:8080`

## 🧪 Run with Docker Compose

```bash
URL=https://www.microsoft.com docker compose -f compose.yml up --build
```

## 🔧 Environment Variable

| Variable | Required | Example                     | Description       |
| -------- | -------- | --------------------------- | ----------------- |
| `URL`    | Yes      | `https://www.microsoft.com` | Upstream base URL |

## 🛡️ Security Notes (Local Testing)

- `X-Forwarded-For` is pinned to direct client IP
- Basic `limit_req` rate limiting
- `server_tokens off`
- `client_max_body_size 10m`
- `X-Frame-Options` / `X-Content-Type-Options` / `Referrer-Policy`

> Note: This setup targets local testing. Add TLS termination and WAF before public exposure.

## 📁 Project Layout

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

## 📜 License

MIT License (`LICENSE`)
