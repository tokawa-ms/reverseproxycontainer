FROM nginx:alpine

# デフォルト設定を削除
RUN rm /etc/nginx/conf.d/default.conf

# テンプレートとエントリポイントをコピー
COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]
