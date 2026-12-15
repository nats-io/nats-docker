FROM alpine:3.25

ENV NATS_SERVER 2.14.11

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
    aarch64) natsArch='arm64'; sha256='c85b76fab00e8b11471bfed1ad4456ad049977154078ffa7fb6d2c3fb9fe9087' ;; \
    armhf) natsArch='arm6'; sha256='9a3f8ce69486d7bcfb5c686382e3c9264b6854dc66a365813ec0acbcda0f5e84' ;; \
    armv7) natsArch='arm7'; sha256='2f83a902e7710bdc31359c5d948c7644a7bbdf612e0bc726f180b20c35b0e611' ;; \
    x86_64) natsArch='amd64'; sha256='8f3a687c2bce0c5fb24755ed8ba2538dce7ac55b8d2076749da2660599abe883' ;; \
    x86) natsArch='386'; sha256='ce11d8c004c4ff1708925deef46c26a02ca110bd514431a4c040d6f84f7482ec' ;; \
    s390x) natsArch='s390x'; sha256='c7cc0112aa7ca1f09d8613cab74a216458c82c80bb6a26163efaf40343682de4' ;; \
    ppc64le) natsArch='ppc64le'; sha256='3f37147c8f72b77ca803c03b5c4a5bb0adf92f2329404f04b0161bb7da0249eb' ;; \
    loong64) natsArch='loong64'; sha256='c251283b8a0660f18b10959086adef67dfd0daa4f7643e785467d29aea923c00' ;; \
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
