#!/usr/bin/env bash
# Runs schema.sql and test.sql on a throwaway PostgreSQL 16 cluster, then removes it.
# Run as a normal user. It listens on a local socket only.
set -euo pipefail
[ "$(id -u)" -ne 0 ] || { echo "run as a non-root user" >&2; exit 1; }
here=$(cd "$(dirname "$0")" && pwd)
bin=${PG_BIN:-/usr/lib/postgresql/16/bin}
port=${PG_PORT:-55497}
dir=$(mktemp -d)
cleanup() { "$bin/pg_ctl" -D "$dir/data" -m immediate stop >/dev/null 2>&1 || true; rm -rf "$dir"; }
trap cleanup EXIT

"$bin/initdb" -D "$dir/data" -U registry_dba -A trust >/dev/null
"$bin/pg_ctl" -D "$dir/data" -l "$dir/log" -w \
  -o "-p $port -k $dir -c listen_addresses=''" start >/dev/null
run() { "$bin/psql" -X -q -v ON_ERROR_STOP=1 -h "$dir" -p "$port" -U registry_dba -d postgres -f "$1"; }
run "$here/schema.sql"
run "$here/test.sql"
