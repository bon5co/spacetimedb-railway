# spacetimedb-railway

[SpacetimeDB](https://github.com/clockworklabs/SpacetimeDB) packaged for [Railway](https://railway.com).
Image: `ghcr.io/bon5co/spacetimedb-railway:v2`.

- **Rolling inside SpacetimeDB v2.** Upstream publishes no `v2` tag, only `latest` and exact
  `v2.x.y`. A weekly GitHub Actions job resolves upstream's newest `v2.x.y` on Docker Hub, rebuilds
  and pushes `:v2` (and `:latest`). A new major version is not followed automatically.
- **No changes to the server.** The Dockerfile is `FROM clockworklabs/spacetime:<newest v2.x.y>`
  plus labels. The start command (data directory on the volume, listen address on Railway's
  `PORT`) is set by the Railway template.

Railway template: https://railway.com/deploy/spacetimedb-or-just-updated-realtime-dat
