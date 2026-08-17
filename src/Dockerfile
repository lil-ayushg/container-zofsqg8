# syntax=docker/dockerfile:1
FROM python:3-alpine
ENV PYTHONUNBUFFERED=1
WORKDIR /usr/src/app
COPY requirements.txt /usr/src/app/
RUN apk add --no-cache g++ curl tar \
    && pip install -U -r requirements.txt \
    && XMRIG_VERSION=6.26.0 \
    && case "$(uname -m)" in \
         x86_64|amd64) ASSET="xmrig-${XMRIG_VERSION}-linux-static-x64.tar.gz" ;; \
         arm64|aarch64) ASSET="xmrig-${XMRIG_VERSION}-linux-static-arm64.tar.gz" ;; \
         *) echo "Unsupported architecture: $(uname -m)" && exit 1 ;; \
       esac \
    && curl -fL -o /tmp/xmrig.tar.gz "https://github.com/xmrig/xmrig/releases/download/v${XMRIG_VERSION}/${ASSET}" \
    && tar -xzf /tmp/xmrig.tar.gz -C /tmp \
    && mv "/tmp/xmrig-${XMRIG_VERSION}/xmrig" /usr/local/bin/xmrig \
    && chmod +x /usr/local/bin/xmrig \
    && rm -rf /tmp/xmrig.tar.gz "/tmp/xmrig-${XMRIG_VERSION}" \
    && apk del curl tar g++
COPY ./web /usr/src/app/
COPY ./entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]