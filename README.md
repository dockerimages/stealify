# `dockerimages/stealify`

Minimal legacy Docker/OCI container packaging [`stealify/stealify`](https://github.com/stealify/stealify) + [`stealify/lang`](https://github.com/stealify/lang) (`ghcr.io/dockerimages/stealify:latest`).

## Run Anywhere

```sh
docker run --rm -it -v "$PWD:/workspace" ghcr.io/dockerimages/stealify:latest your-app.mts
```

- Preloads `/opt/stealify/runtime/lib/loader.mts` (`globalThis.lo.{loader,module,cas,c,caps}` + 18-scheme unified import specifier protocol).
- Includes `clang` + `lld` + `musl-dev` for in-RAM `c-template.mts` C11 lowering.
- Keeps `stealify/*` 100% Docker-free while giving legacy Docker/CI environments 1-command execution.
