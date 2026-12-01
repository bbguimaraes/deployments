#!/usr/bin/env bash
set -euo pipefail

VOL=/mnt/bbguimaraes1-vol/icinga
PHP=php-legacy

main() {
    [[ "$#" -eq 0 ]] && { start; return; }
    local cmd=$1; shift
    case "$cmd" in
    container) container "$@";;
    cli) cli "$@";;
    web) web "$@";;
    *) usage;;
    esac
}

usage() {
    cat <<EOF
Usage: $0 CMD ARGS...

Commands:

    [web] cli [ARG...]
    container [ARG...]
    web php [ARG...]
EOF
    return 1
}

start() {
    local vol=/mnt/bbguimaraes1-vol/icinga
    exec podman run \
        --name icinga-icinga \
        --replace \
        --detach \
        --user 1000190000:users \
        --network icinga \
        --read-only \
        --tmpfs /var/run/icinga2:U \
        --tmpfs /var/cache/icinga2:U \
        --volume "$vol/etc:/etc/icinga2:z" \
        --volume "$vol/log:/var/log/icinga2:z" \
        --volume "$vol/lib:/var/lib/icinga2:z" \
        --env ICINGA2_USER=1000190000 \
        --env ICINGA2_GROUP=users \
        icinga-icinga \
        "$@"
}

web_php() { container exec icinga-web "$PHP" "$@"; }
cli() { podman exec icinga-icinga /bin/icinga2 "$@"; }
web_cli() { web_php /bin/icingacli "$@"; }

web() {
    [[ "$#" -eq 0 ]] && usage
    local cmd=$1; shift
    case "$cmd" in
    cli) web_cli "$@";;
    *) usage;;
    esac
}

main "$@"
