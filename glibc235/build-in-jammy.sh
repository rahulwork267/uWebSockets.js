#!/bin/sh
# Runs inside ubuntu:22.04 (glibc 2.35): builds uWS.js linux x64 binaries from /src.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq build-essential clang-15 libstdc++-12-dev cmake perl curl ca-certificates zlib1g-dev git >/dev/null
cd /src
# Upstream uses clang-18 (not in jammy's repos); clang-15 is the newest jammy ships.
sed -i 's/"clang-18"/"clang-15"/; s/"clang++-18"/"clang++-15"/' build.c
cc build.c -o /tmp/uwsbuild
/tmp/uwsbuild
ls -l dist/
