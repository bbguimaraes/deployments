#!/bin/bash
set -euo pipefail

vol=/mnt/bbguimaraes1-vol/icinga/web
exec podman run \
    --name icinga-web \
    --replace \
    --detach \
    --user 1000190000:users \
    --network icinga \
    --read-only \
    --tmpfs /var/run/icinga2 \
    --tmpfs /var/cache/icinga2 \
    --volume "$vol/etc:/etc/icingaweb2:Z" \
    --volume "$vol/lib:/var/lib/icingaweb2:z" \
    icinga-web \
    "$@"
