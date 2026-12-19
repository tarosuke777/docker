#!/bin/sh
set -eu

if [ -z "${ATLAS_DB_URL:-}" ]; then
  secret_file="${ATLAS_DB_PASSWORD_FILE:-/run/secrets/mysql_hms_user_password}"
  if [ -r "$secret_file" ]; then
    db_pass=$(tr -d '\r\n' < "$secret_file")
    db_host="${ATLAS_DB_HOST:-home-db-mariadb}"
    db_port="${ATLAS_DB_PORT:-3306}"
    db_name="${ATLAS_DB_NAME:-hms}"
    db_user="${ATLAS_DB_USER:-hms}"
    export ATLAS_DB_URL="mysql://${db_user}:${db_pass}@${db_host}:${db_port}/${db_name}"
  fi
fi

if [ -z "${ATLAS_DEV_URL:-}" ]; then
  secret_file="${ATLAS_DEV_PASSWORD_FILE:-${ATLAS_DB_PASSWORD_FILE:-/run/secrets/mysql_hms_user_password}}"
  if [ -r "$secret_file" ]; then
    db_pass=$(tr -d '\r\n' < "$secret_file")
    db_host="${ATLAS_DEV_HOST:-${ATLAS_DB_HOST:-home-db-mariadb}}"
    db_port="${ATLAS_DEV_PORT:-${ATLAS_DB_PORT:-3306}}"
    db_dev_name="${ATLAS_DEV_NAME:-hms_atlas_dev}"
    db_user="${ATLAS_DEV_USER:-${ATLAS_DB_USER:-hms}}"
    export ATLAS_DEV_URL="mysql://${db_user}:${db_pass}@${db_host}:${db_port}/${db_dev_name}"
  fi
fi

exec atlas "$@"
