FROM alpine:3.19

ARG V2RAY_VERSION=5.15.1

WORKDIR /app

RUN apk add --no-cache curl unzip ca-certificates \
 && curl -L -o v2ray.zip https://github.com/v2fly/v2ray-core/releases/download/v${V2RAY_VERSION}/v2ray-linux-64.zip \
 && unzip v2ray.zip \
 && chmod +x v2ray

COPY config.json /app/config.json

ENV PORT=8080
EXPOSE 8080

CMD ["./v2ray", "run", "-config", "config.json"]
