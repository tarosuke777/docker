---
name: jenkins-build
description: Trigger a Jenkins parameterized build (BRANCH_NAME) using the current repository directory name as the Jenkins job name. Use when asked to run or queue a Jenkins build from the CLI.
---

# Jenkins Build Trigger

カレントリポジトリのディレクトリ名を Jenkins ジョブ名（`/job/<repo-dir>/buildWithParameters`）として使い、`BRANCH_NAME` パラメータ付きでビルドを投入する。

## 前提・認証情報の読み込み

- `JENKINS_URL` が未設定の場合は `[https://jnk.home.arpa](https://jnk.home.arpa)` を既定とする。
- `JENKINS_USER` / `JENKINS_API_TOKEN` が環境変数に無い場合、`/run/secrets/JENKINS_USER` および `/run/secrets/JENKINS_API_TOKEN` から改行（`\r`, `\n`）を除去して読み込む。
- 秘密情報（トークン・ユーザー名）はログや出力に表示しない。

## 実行手順

1. リポジトリルート（またはカレントディレクトリ）のベース名を取得する。
   ```bash
   JOB_NAME="$(basename "$(git rev-parse --show-toplevel 2>/dev/null || pwd)")"
   ```
2. 対象ブランチを決定する（明示指定がなければ `main`）。
3. 以下のコマンドでビルドを投入する（自己署名/内部CAの暫定対応として `-k` を使用）。
   ```bash
   JENKINS_URL="${JENKINS_URL:-https://jnk.home.arpa}"
   JENKINS_URL="${JENKINS_URL%/}"

   if [ -z "${JENKINS_USER:-}" ] && [ -r /run/secrets/JENKINS_USER ]; then
     JENKINS_USER="$(tr -d '\r\n' < /run/secrets/JENKINS_USER)"
   fi
   if [ -z "${JENKINS_API_TOKEN:-}" ] && [ -r /run/secrets/JENKINS_API_TOKEN ]; then
     JENKINS_API_TOKEN="$(tr -d '\r\n' < /run/secrets/JENKINS_API_TOKEN)"
   fi

   curl -i -sS -X POST -k \
     -u "${JENKINS_USER}:${JENKINS_API_TOKEN}" \
     --data-urlencode "json={\"parameter\":[{\"name\":\"BRANCH_NAME\",\"value\":\"${BRANCH_NAME}\"}]}" \
     "${JENKINS_URL}/job/${JOB_NAME}/buildWithParameters"
   ```

## 確認・失敗時の扱い

- `HTTP/1.1 201` または `HTTP/2 201` と `Location:` ヘッダが返ればキュー投入成功。
- `404` の場合は `JOB_NAME` と Jenkins 側のジョブ名（フォルダ階層含むか）の不一致を疑う。
- `403` の場合は API トークン権限または CSRF（Crumb）設定を確認する。