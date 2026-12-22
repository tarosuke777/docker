#!/bin/sh
set -eu

SECRET_FILE="${VALKEY_PASSWORD_FILE:-/run/secrets/valkey_password}"

if [ ! -r "$SECRET_FILE" ]; then
  echo "ERROR: password file not readable: $SECRET_FILE" >&2
  exit 1
fi

# 末尾の改行や CR を除去
PASS="$(tr -d '\r\n' < "$SECRET_FILE")"

if [ -z "$PASS" ]; then
  echo "ERROR: password is empty: $SECRET_FILE" >&2
  exit 1
fi

# valkey-server と healthcheck の両方から参照できるよう環境変数へ渡す（必要なら）
export VALKEY_PASSWORD="$PASS"

exec valkey-server \
  --appendonly yes \
  --appendfsync everysec \
  --save "" \
  --maxmemory 256mb \
  --maxmemory-policy volatile-ttl \
  --requirepass "$PASS"
