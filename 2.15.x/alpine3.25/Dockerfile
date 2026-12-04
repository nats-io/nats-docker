FROM alpine:3.25

ENV NATS_SERVER 2.15.4-RC.2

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
    aarch64) natsArch='arm64'; sha256='29899b3eddc37d60ca08f391d091786a7de16e834328d35a5bde4833dafc58b9' ;; \
    armhf) natsArch='arm6'; sha256='8479834f3eace6923ce4d2ec956dfcfd369254302256344e7bcafc64130bb1b0' ;; \
    armv7) natsArch='arm7'; sha256='4d4d4108777c3b11f0994ad8c974f1be15fc427910a366778ccf2b72e56386b5' ;; \
    x86_64) natsArch='amd64'; sha256='3676ccae28187c065fa0d11fef848a669e64c9a6dda023c58c8bc8779359e086' ;; \
    x86) natsArch='386'; sha256='19eceec7428c599c7e4b8ba96c08e078f6bd8105d9cfb245e77f50b21957e53b' ;; \
    s390x) natsArch='s390x'; sha256='06b27b1a49e2f1cbbd83a4c00e1b0739e79e4b80c691ef7ce2e426b7e6c0c340' ;; \
    ppc64le) natsArch='ppc64le'; sha256='33d5819e00ba03b0c8c9c0f36950ca228a28fa1c33f34cf2050c5e572c010ab7' ;; \
    loong64) natsArch='loong64'; sha256='44df897eb7abbd2ea4d385635f5b77c52b406a732ef1e27960de4bed35d91dc9' ;; \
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
