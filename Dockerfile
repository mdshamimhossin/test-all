FROM alpine:3.20

RUN apk add --no-cache ca-certificates curl unzip stunnel gettext-envsubst \
 && mkdir -p /usr/local/bin /etc/xray /etc/stunnel \
 && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip /tmp/xray.zip xray -d /usr/local/bin \
 && chmod +x /usr/local/bin/xray \
 && rm /tmp/xray.zip

COPY config.json /etc/xray/config.template.json
COPY stunnel-client.conf /etc/stunnel/client.conf
COPY start.sh /start.sh

RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/start.sh"]
