FROM debian:bookworm-slim@sha256:8fc23199a66929a35c183c2592c022cd5a99f07fd512fc0e1b9cee4b7329fe2c AS linux.git

WORKDIR /src

ARG DEBIAN_FRONTEND=noninteractive

# hadolint ignore=DL3008
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    bc \
    binutils \
    bison \
    build-essential \
    ca-certificates \
    cpio \
    flex \
    git \
    libelf-dev \
    libncurses-dev \
    libssl-dev \
    vim-tiny \
    zstd \
    && rm -rf /var/lib/apt/lists/*

ARG KERNEL_BRANCH=6.1
# renovate: datasource=github-tags depName=gregkh/linux
ARG KERNEL_COMMIT=bba45698ca6fbf59c8640ade52f99d6085ef2b71
ARG KERNEL_VERSION=6.1.196

# Fail unless the tag resolves to the pinned commit.
RUN git clone --depth 1 -c advice.detachedHead=false \
    --branch "v${KERNEL_VERSION}" https://github.com/gregkh/linux.git . \
    && actual="$(git rev-parse HEAD)" \
    && if [ "${actual}" != "${KERNEL_COMMIT}" ]; then \
        echo "v${KERNEL_VERSION} is ${actual}, expected ${KERNEL_COMMIT}" >&2; \
        exit 1; \
    fi

COPY patches/${KERNEL_BRANCH}/*.patch ./

RUN git apply -v ./*.patch

COPY config/${KERNEL_BRANCH}/*.config ./

RUN cp "microvm-kernel-$(uname -m)-${KERNEL_BRANCH}.config" .config

###############################################

FROM linux.git AS vmlinux-arm64
RUN make Image -j"$(nproc)"
# hadolint ignore=DL3059
RUN zstd --compress --no-progress --force --rm -9 arch/arm64/boot/Image -o vmlinux.bin.zst

FROM linux.git AS vmlinux-amd64
RUN make vmlinux -j"$(nproc)"
# hadolint ignore=DL3059
RUN zstd --compress --no-progress --force --rm -9 vmlinux -o vmlinux.bin.zst

# hadolint ignore=DL3006
FROM vmlinux-${TARGETARCH} AS vmlinux

###############################################

FROM scratch AS vmlinux-out

COPY --from=vmlinux /src/vmlinux.bin.zst /vmlinux.bin.zst
