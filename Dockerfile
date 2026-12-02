# SPDX-License-Identifier: BSD-3-Clause
# dockerimages/stealify — Minimal OCI container for stealify/stealify + stealify/lang
FROM node:24-alpine

LABEL org.opencontainers.image.source="https://github.com/dockerimages/stealify" \
      org.opencontainers.image.description="Stealify runtime (stealify/stealify) + Stealify Lang (stealify/lang) OCI container" \
      org.opencontainers.image.licenses="BSD-3-Clause"

RUN apk add --no-cache git ca-certificates clang lld musl-dev

WORKDIR /opt/stealify
RUN git clone --depth 1 https://github.com/stealify/stealify.git /opt/stealify/runtime && \
    git clone --depth 1 https://github.com/stealify/lang.git /opt/stealify/lang

ENV STEALIFY_HOME=/opt/stealify \
    STEALIFY_RUNTIME=/opt/stealify/runtime \
    STEALIFY_LANG=/opt/stealify/lang \
    AWESOME_OCI_ROOT=/var/lib/awesome-oci

WORKDIR /workspace
ENTRYPOINT ["node", "--import", "/opt/stealify/runtime/lib/loader.mts"]
CMD ["--version"]
