FROM alpine:3.20

ARG UUID
ARG WS_PATH
ENV UUID=$UUID \
    WS_PATH=$WS_PATH \
    PORT=3000

RUN apk add --no-cache ca-certificates curl unzip nginx \
    && curl -fsSL -o /tmp/xray.zip \
       https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    && unzip -o /tmp/xray.zip -d /usr/local/bin xray \
    && chmod +x /usr/local/bin/xray \
    && rm -f /tmp/xray.zip \
    && mkdir -p /run/nginx /var/www/html

COPY index.html /var/www/html/index.html
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 3000

CMD ["/entrypoint.sh"]
