# SpacetimeDB for Railway, rolling inside the SpacetimeDB v2 line.
#
# Upstream publishes no `v2` tag (only `latest` and exact `v2.x.y`), so the scheduled build in
# .github/workflows/publish.yml resolves the newest v2.x.y on Docker Hub, passes it as
# SPACETIMEDB_TAG, and pushes ghcr.io/bon5co/spacetimedb-railway:v2 (and :latest).
# The default below names the line, not a tag that exists: build through CI, or pass the build arg.
# The image adds nothing to upstream; it exists so a Railway template can name a tag that follows
# the v2 line. The start command, data directory and port live in the Railway template.
# upstream: clockworklabs/SpacetimeDB
ARG SPACETIMEDB_TAG=v2
FROM clockworklabs/spacetime:${SPACETIMEDB_TAG}

ARG SPACETIMEDB_TAG
LABEL org.opencontainers.image.source="https://github.com/bon5co/spacetimedb-railway" \
      io.bon5co.spacetimedb.upstream-tag="${SPACETIMEDB_TAG}"
