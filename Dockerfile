ARG ALPINE_VER=3.24.4
ARG GLIBC_VER=2.39
ARG GO_VER=1.26.11
ARG GH_CLI_VER=2.106.0
ARG GTB_CLI_VER=2.1.2

# STAGE: Install Tool for CircleCI environment plus some
FROM kohirens/gnu-glibc:${GLIBC_VER}-alpine${ALPINE_VER} AS release

ARG ALPINE_VER
ARG GLIBC_VER
ARG GO_VER
ARG GH_CLI_VER
ARG GTB_CLI_VER

RUN apk --progress --purge --no-cache upgrade \
 && apk --no-progress --purge --no-cache add --upgrade --repository=http://dl-cdn.alpinelinux.org/alpine/edge/community\
    bash \
    curl \
    docker \
    gettext \
    git \
    openssh \
    zip \
 && apk --progress --purge --no-cache upgrade \
 && rm -vrf /var/cache/apk/*

RUN curl -LO https://github.com/cli/cli/releases/download/v${GH_CLI_VER}/gh_${GH_CLI_VER}_linux_amd64.tar.gz \
 && tar -xzvf ./gh_${GH_CLI_VER}_linux_amd64.tar.gz \
 && mv gh_${GH_CLI_VER}_linux_amd64/bin/gh /usr/local/bin \
 && rm -rf gh_${GH_CLI_VER}_linux_amd64 \
    gh_${GH_CLI_VER}_linux_amd64.tar.gz \
 && gh --version

RUN curl -LO https://github.com/kohirens/git-tool-belt/releases/download/${GTB_CLI_VER}/git-tool-belt-linux-amd64.tar.gz \
 && tar -xzvf ./git-tool-belt-linux-amd64.tar.gz \
 && chmod +x git-tool-belt-linux-amd64 \
 && mv git-tool-belt-linux-amd64 /usr/local/bin/git-tool-belt \
 && rm -rf git-tool-belt-linux-amd64.tar.gz

RUN apk --progress --purge --no-cache upgrade \
 && apk --no-progress --purge --no-cache add --upgrade --repository=http://dl-cdn.alpinelinux.org/alpine/edge/community \
    go \
 && apk --progress --purge --no-cache upgrade \
 && rm -vrf /var/cache/apk/*

COPY ./start.sh /usr/local/bin

SHELL [ "/bin/bash", "-c" ]

ENTRYPOINT [ ]

CMD [ ]
