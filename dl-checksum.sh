#!/usr/bin/env sh
set -e
MIRROR=https://github.com/sbt/sbt/releases/download

dl_ver()
{
    ver=$1
    file="sbt-${ver}.tgz"
    url="${MIRROR}/v${ver}/${file}"
    # https://github.com/sbt/sbt/releases/download/v1.11.0/sbt-1.11.0.tgz.sha256
    sum=$(curl -fsSL --proto '=https' --tlsv1.2 "${url}.sha256" | awk 'NR == 1 {print $1}')
    if ! printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$'; then
        echo "no valid sha256 at ${url}.sha256" >&2
        exit 1
    fi

    printf "  # %s\n" "$url"
    printf "  '%s': sha256:%s\n" "$ver" "$sum"
}

for v in "${@:-2.1.2}"; do
    dl_ver "$v"
done
