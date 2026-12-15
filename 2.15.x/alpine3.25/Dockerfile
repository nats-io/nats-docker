FROM alpine:3.25

ENV NATS_SERVER 2.15.4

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
    aarch64) natsArch='arm64'; sha256='8ce448e40add804c5ed7be3fffe6d0e821d62afe4206c3241dad5c1266434d93' ;; \
    armhf) natsArch='arm6'; sha256='c3b8d24c07c9d359dc7abd457a373d5293f6e538fb3c09f52010304f98e995d0' ;; \
    armv7) natsArch='arm7'; sha256='7994e06dd65e9afc2b98fcd716585873c06eff5e019c0934edd9e393ec455110' ;; \
    x86_64) natsArch='amd64'; sha256='f18e89a0646174fef4eae3ba9f6e8bec96f277657f089f1c2e6b51d3f37b9d85' ;; \
    x86) natsArch='386'; sha256='c087aef973aa7a694801dc6e40eac52e287e2d9ed91c03fe8e3a698ec85fc0c8' ;; \
    s390x) natsArch='s390x'; sha256='a167dfa2edf79278f30a05e9d37c4fbb9f3b42ca0489b577a74689cef6ef2f2e' ;; \
    ppc64le) natsArch='ppc64le'; sha256='23bedda072781833e9ae83d0a2c1d3b1a906ec856c746b036bcc4f49957aabc5' ;; \
    loong64) natsArch='loong64'; sha256='562e6738d8271a3f389042206c9d7c8a1b7f013a375300c06d59ab8acb188341' ;; \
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
