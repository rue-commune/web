#!/bin/bash
set -euo pipefail

echo; echo "==== packages-runtime.sh ===="

export DEBIAN_FRONTEND=noninteractive

apt-get update

# bin/hugo downloads the pinned Hugo release with curl and checks it with
# sha256sum; Hugo itself is a static binary.
apt-get install -y                              \
    ca-certificates                             \
    curl                                        \
    git                                         \
