#!/bin/bash
set -euo pipefail

exec podman run \
    --name icinga-redis \
    --replace \
    --detach \
    --user 1000190000:users \
    --network icinga \
    --read-only \
    icinga-redis \
    /etc/valkey/valkey.conf \
    --protected-mode no \
    "$@"
