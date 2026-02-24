#!/bin/sh
set -e

if [ -z "${URL}" ]; then
    echo "ERROR: URL environment variable is not set." >&2
    exit 1
fi

# URL からホスト名を抽出（例: https://foo.example.com/path → foo.example.com）
BACKEND_HOST=$(echo "${URL}" | sed -E 's|^https?://([^/:]+).*|\1|')
export BACKEND_HOST

echo "Starting reverse proxy \u2192 ${URL} (host: ${BACKEND_HOST})"

# URL と BACKEND_HOST のみを置換し、nginx 変数($host 等)はそのままにする
envsubst '$URL $BACKEND_HOST' < /etc/nginx/nginx.conf.template > /etc/nginx/conf.d/default.conf

exec "$@"
