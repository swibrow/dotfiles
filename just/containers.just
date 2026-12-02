# Container helpers. Used via the global justfile: `just -g containers <recipe>`.

# Stop every running container in Docker and Apple container, skipping a runtime that is down
stop:
    #!/usr/bin/env zsh
    set -euo pipefail
    if docker info &>/dev/null; then
        ids=(${(f)"$(docker ps -q)"})
        if (( $#ids )); then
            docker stop $ids
        fi
    fi
    if container system status &>/dev/null; then
        container stop --all
    fi
