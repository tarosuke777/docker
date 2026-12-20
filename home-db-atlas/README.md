# Atlas Schema Management (`hms` / `hb` / `hv`)

MariaDB 11.8 (`home-db-mariadb:3306`) 上のデータベーススキーマを、Atlas（宣言的ワークフロー）で管理するための構成と運用手順です。\
Docker Secrets から `entrypoint.sh` 経由で接続 URL を組み立てるため、平文パスワードを `compose.yaml` や `atlas.hcl` に書かずに運用できます。

## 構成

* **対象 DB**: `hms`（現状運用中）、`hb` / `hv`（順次展開予定）
* **Dev DB**: 外部の Docker-in-Docker を使わず、同一 MariaDB インスタンス上の専用 DB（例: `hms_atlas_dev`）を `dev` として利用
* **除外対象**: `flyway_schema_history`、`vector_store`（型互換性や履歴管理の衝突回避のため `exclude` に指定）
* **エントリポイント**: `entrypoint.sh` が Docker Secrets を読み込み、`ATLAS_DB_URL` / `ATLAS_DEV_URL` を生成してから `exec atlas "$@"` を実行

## ファイル例

### `atlas.hcl`

`v1.4.7-522334c-canary` 環境では `env` ブロック内で `dev-url` ではなく `dev` を指定します。

```hcl
env "hms" {
  src     = "file://schema.sql"
  url     = getenv("ATLAS_DB_URL")
  dev     = getenv("ATLAS_DEV_URL")
  exclude = ["flyway_schema_history", "vector_store"]

  diff {
    skip {
      drop_table  = true
      drop_column = true
    }
  }
}
```

### `entrypoint.sh`

```sh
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
  secret_file="${ATLAS_DB_PASSWORD_FILE:-/run/secrets/mysql_hms_user_password}"
  if [ -r "$secret_file" ]; then
    db_pass=$(tr -d '\r\n' < "$secret_file")
    db_host="${ATLAS_DB_HOST:-home-db-mariadb}"
    db_port="${ATLAS_DB_PORT:-3306}"
    db_dev_name="${ATLAS_DB_DEV_NAME:-hms_atlas_dev}"
    db_user="${ATLAS_DB_USER:-hms}"
    export ATLAS_DEV_URL="mysql://${db_user}:${db_pass}@${db_host}:${db_port}/${db_dev_name}"
  fi
fi

exec atlas "$@"
```

## 基本コマンド

### イメージのビルド（`entrypoint.sh` / `Dockerfile` 変更時）

```bash
docker compose --profile tools build atlas
```

### 差分確認（Dry Run）

```bash
docker compose --profile tools run --rm atlas schema apply --env hms --dry-run
```

### スキーマ適用

```bash
docker compose --profile tools run --rm atlas schema apply --env hms
```

### バージョン確認

```bash
docker compose --profile tools run --rm atlas version
```

## `hb` / `hv` への横展開メモ

1. MariaDB 側に `hb_atlas_dev` / `hv_atlas_dev` を用意し、対象ユーザーに必要な権限を付与する。
2. `compose.yaml` に `hb` / `hv` 用のシークレット・環境変数（またはサービス定義）を追加する。
3. `atlas.hcl` に `env "hb"` / `env "hv"` ブロックを追加し、`exclude` や `diff.skip` を揃える。

## トラブルシューティング

* **`Error: --dev-url cannot be empty.`**
  * `atlas.hcl` の `env` ブロックで `dev = getenv("ATLAS_DEV_URL")` になっているか確認する。
  * `entrypoint.sh` のログ出力は、`schema.sql` へリダイレクトするコマンドを汚さないよう標準エラー（`>&2`）に出す。
* **`docker: run container ... exec: "docker": executable file not found in $PATH`**
  * `docker://...` ではなく、既存の MariaDB 上の `*_atlas_dev` を `dev` として使う構成を維持する。
* **PowerShell での実行時**
  * `|| true` などの Bash 構文がそのまま解釈されないよう、コマンドを分けて実行する。