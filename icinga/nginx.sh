#!/bin/bash
set -euo pipefail

vol=/mnt/bbguimaraes1-vol/icinga
exec podman run \
    --name icinga-nginx \
    --replace \
    --detach \
    --user 1000190000:users \
    --network icinga \
    --read-only \
    --tmpfs /run/nginx \
    --tmpfs /var/lib/nginx \
    icinga-nginx \
    "$@"
