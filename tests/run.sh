#!/usr/bin/env bash
set -euo pipefail
bin=$(realpath "$1")
cd "$2"
exec "$bin"
