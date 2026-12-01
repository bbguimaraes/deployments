#!/bin/bash
set -euo pipefail

vol=/mnt/bbguimaraes1-vol/icinga/db
exec podman run \
    --name icinga-db \
    --replace \
    --detach \
    --user 1000190000:users \
    --network icinga \
    --read-only \
    --volume "$vol/etc:/etc/icingadb:Z" \
    --entrypoint '["icingadb", "--config", "/etc/icingadb/config.yml"]' \
    icinga-web \
    "$@"
