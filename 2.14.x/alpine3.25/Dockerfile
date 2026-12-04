FROM alpine:3.25

ENV NATS_SERVER 2.14.11-RC.2

LABEL org.opencontainers.image.title="NATS Server" \
      org.opencontainers.image.description="NATS is an open-source, high-performance, cloud native messaging system." \
      org.opencontainers.image.url="https://nats.io" \
      org.opencontainers.image.documentation="https://docs.nats.io" \
      org.opencontainers.image.source="https://github.com/nats-io/nats-docker" \
      org.opencontainers.image.vendor="NATS.io" \
      org.opencontainers.image.licenses="Apache-2.0" \
      org.opencontainers.image.version="${NATS_SERVER}"

RUN set -eux; \
    apkArch="$(apk --print-arch)"; \
    case "$apkArch" in \
    aarch64) natsArch='arm64'; sha256='5431dce12cb26e5adf0d620026a21f51812e5bf35b1d7feee711aa333a3800e1' ;; \
    armhf) natsArch='arm6'; sha256='257c81c13fb1bc0f0858e4eb05f7e0a36a2c3073ebf5c7862aee92d9c88ed33e' ;; \
    armv7) natsArch='arm7'; sha256='afddeffa955db34b0a2528afc2b91f18d0050a943f8cb8640c2f41f58b2c8420' ;; \
    x86_64) natsArch='amd64'; sha256='b53f71fe9f725ffec077b6f00cde904ebdef4f86dc80d925dcb37fa8d77db56f' ;; \
    x86) natsArch='386'; sha256='d1be9f84e3d90bda51a7e543955b505b603e70050be2c1c655522b2bee0703fd' ;; \
    s390x) natsArch='s390x'; sha256='52e4e1805c6703b0b512cfb99d2d21ccaf3419abb9961327a15c11116896f74b' ;; \
    ppc64le) natsArch='ppc64le'; sha256='ef0f348b2da929e00614d017bce99132a94a027f85a7e99adf22569cd197da82' ;; \
    loong64) natsArch='loong64'; sha256='29264e69b9e6cc9674579710bde51f1f3e905cc287d046d8e622b38c90727163' ;; \
    *) echo >&2 "error: $apkArch is not supported!"; exit 1 ;; \
    esac; \
    \
    wget -O nats-server.tar.gz "https://github.com/nats-io/nats-server/releases/download/v${NATS_SERVER}/nats-server-v${NATS_SERVER}-linux-${natsArch}.tar.gz"; \
    echo "${sha256} *nats-server.tar.gz" | sha256sum -c -; \
    \
    apk add --no-cache ca-certificates tzdata; \
    \
    tar -xf nats-server.tar.gz; \
    rm nats-server.tar.gz; \
    mv "nats-server-v${NATS_SERVER}-linux-${natsArch}/nats-server" /usr/local/bin; \
    rm -rf "nats-server-v${NATS_SERVER}-linux-${natsArch}";

COPY nats-server.conf /etc/nats/nats-server.conf
COPY docker-entrypoint.sh /usr/local/bin

EXPOSE 4222 8222 6222
ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["nats-server", "--config", "/etc/nats/nats-server.conf"]
