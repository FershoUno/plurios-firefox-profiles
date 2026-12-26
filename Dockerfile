FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    coreutils \
    dpkg-dev \
    fakeroot \
    findutils \
    gawk \
    git \
    jq \
    sed \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /tmp
CMD ["bash"]
