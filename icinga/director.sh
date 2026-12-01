#!/bin/bash
set -euo pipefail

vol=/mnt/bbguimaraes1-vol/icinga/web
exec podman run \
    --name icinga-director \
    --replace \
    --detach \
    --user 1000190000:users \
    --network icinga \
    --read-only \
    --volume "$vol/etc:/etc/icingaweb2:Z" \
    --entrypoint '["php-legacy", "/bin/icingacli", "director", "daemon", "run"]' \
    icinga-web \
    "$@"
