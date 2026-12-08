# Valkey Docker Container Image

[![Build Status](https://github.com/wodby/valkey/workflows/Build%20docker%20image/badge.svg)](https://github.com/wodby/valkey/actions)
[![Docker Pulls](https://img.shields.io/docker/pulls/wodby/valkey.svg)](https://hub.docker.com/r/wodby/valkey)
[![Docker Stars](https://img.shields.io/docker/stars/wodby/valkey.svg)](https://hub.docker.com/r/wodby/valkey)

## Docker Images

Use image revision tags such as `wodby/valkey:9-rN` to select a Wodby image revision.
Major and minor tags use the repository release number, starting at `r0`. Full-version tags such as
`wodby/valkey:9.0.6-r0` start at `r0` for each exact upstream version.
Every published versioned revision tag has a matching annotated Git tag pointing to its release commit.
Existing tags remain available after support for their major or minor version ends.
See [release tags](https://github.com/wodby/valkey/tags) for available revisions and the [image revision policy](https://github.com/wodby/images#image-revisions) for upgrade guidance.
Previously published image tags remain available.

Overview:

- All images are based on Alpine Linux
- Base image: [valkey/valkey](https://github.com/valkey-io/valkey-container)
- [GitHub actions builds](https://github.com/wodby/valkey/actions)
- [Docker Hub](https://hub.docker.com/r/wodby/valkey)

[_(Dockerfile)_]: https://github.com/wodby/valkey/tree/master/Dockerfile

Supported tags and respective `Dockerfile` links:

- `9.2`, `9`, `latest` [_(Dockerfile)_]
- `9.1` [_(Dockerfile)_]
- `9.0` [_(Dockerfile)_]
- `8.1`, `8` [_(Dockerfile)_]
- `8.0` [_(Dockerfile)_]
- `7.2`, `7` [_(Dockerfile)_]

All images built for `linux/amd64` and `linux/arm64`

## Environment Variables

| Variable                           | Default Value           | Description                                                                                      |
|------------------------------------|-------------------------|--------------------------------------------------------------------------------------------------|
| `VALKEY_ACTIVE_REHASHING`          | `yes`                   |                                                                                                  |
| `VALKEY_APPENDONLY`                | `yes`                   | Used only when `VALKEY_SAVE_TO_DISK` set                                                         |
| `VALKEY_APPENDFSYNC`               | `everysec`              |                                                                                                  |
| `VALKEY_DATABASES`                 | `16`                    |                                                                                                  |
| `VALKEY_DBFILENAME`                | `dump.rdb`              |                                                                                                  |
| `VALKEY_LATENCY_MONITOR_THRESHOLD` | `0`                     |                                                                                                  |
| `VALKEY_LIST_MAX_ZIPLIST_ENTRIES`  | `512`                   |                                                                                                  |
| `VALKEY_LIST_MAX_ZIPLIST_VALUE`    | `64`                    |                                                                                                  |
| `VALKEY_LOGFILE`                   |                         |                                                                                                  |
| `VALKEY_LUA_TIME_LIMIT`            | `5000`                  |                                                                                                  |
| `VALKEY_MAXMEMORY`                 | `128m`                  |                                                                                                  |
| `VALKEY_MAXMEMORY_POLICY`          | `allkeys-lru`           |                                                                                                  |
| `VALKEY_MAXMEMORY_SAMPLES`         | `3`                     |                                                                                                  |
| `VALKEY_NOTIFY_KEYSPACE_EVENTS`    |                         |                                                                                                  |
| `VALKEY_PASSWORD`                  |                         |                                                                                                  |
| `VALKEY_SAVE_TO_DISK`              |                         | When set to any value valkey will save data to disk, by default hybrid method (both RDB and AOF) |
| `VALKEY_SAVES`                     | `900:1/300:10/60:10000` | Used only when `VALKEY_SAVE_TO_DISK` set                                                         |
| `VALKEY_SET_MAX_INTSET_ENTRIES`    | `512`                   |                                                                                                  |
| `VALKEY_SLOWLOG_MAX_LEN`           | `32`                    |                                                                                                  |
| `VALKEY_SLOWLOG_SLOWER_THAN`       | `10000`                 |                                                                                                  |
| `VALKEY_TCP_BACKLOG`               | `511`                   |                                                                                                  |
| `VALKEY_TCP_KEEPALIVE`             | `60`                    |                                                                                                  |
| `VALKEY_TIMEOUT`                   | `300`                   |                                                                                                  |

## Orchestration Actions

Usage:

```
make COMMAND [params ...]
 
commands:
    check-ready host max_try wait_seconds delay_seconds
    flushall host
    
default params values:
    host localhost
    max_try 1
    wait_seconds 1
    delay_seconds 0
```

## Deployment

Deploy Valkey to your server via [![Wodby](https://www.google.com/s2/favicons?domain=wodby.com) Wodby](https://wodby.com/).

## Building with pinned base images

Build with the Makefile to use the base image digests in `base-images.mk`. Local
builds and CI resolve the same version and variant to the same multi-platform
image. A version without a pin fails before the build starts.

When adding a supported base version or variant, add its image index digest to
`base-images.mk`. For a custom build, override `BASE_IMAGE` with a complete
`repository:tag@sha256:...` reference.
