mkdir -p .agents/skills/hms-api-spec && cat <<'EOF' > .agents/skills/hms-api-spec/SKILL.md
---
name: hms-api-spec
description: Fetch and summarize the OpenAPI 3.0 specification from [https://api.hms.home.arpa/openapi-3.0.json](https://api.hms.home.arpa/openapi-3.0.json) (with fallback to Swagger UI discovery) for API design, client code, or endpoint checks.
---

# HMS API Spec Fetcher

`[https://api.hms.home.arpa/openapi-3.0.json](https://api.hms.home.arpa/openapi-3.0.json)` から OpenAPI 3.0 仕様を取得し、必要なエンドポイントやスキーマを抽出する。

## 前提・TLSの扱い

- 既定の仕様URLは `[https://api.hms.home.arpa/openapi-3.0.json](https://api.hms.home.arpa/openapi-3.0.json)`。
- `.home.arpa` の内部証明書で検証失敗する場合は、切り分け用に `curl -k` を使う（恒久運用はCA証明書登録を優先）。
- 認証が必要な場合は、必要に応じてヘッダやシークレットを付与する（秘密情報は出力しない）。

## 取得手順

1. `openapi-3.0.json` を取得する（失敗時のみ従来候補へフォールバック）。
   ```bash
   SPEC_URL="${HMS_OPENAPI_URL:-https://api.hms.home.arpa/openapi-3.0.json}"
   code=$(curl -ksS -o /tmp/hms-spec.json -w "%{http_code}" "${SPEC_URL}" || true)
   echo "${SPEC_URL} -> ${code}"
   if [ "$code" != "200" ]; then
     BASE="https://api.hms.home.arpa"
     for path in /swagger/doc.json /openapi.json /v3/api-docs; do
       code=$(curl -ksS -o /tmp/hms-spec.json -w "%{http_code}" "${BASE}${path}" || true)
       echo "${BASE}${path} -> ${code}"
       [ "$code" = "200" ] && break
     done
   fi
   ```
2. `/tmp/hms-spec.json` が有効な JSON（`openapi` / `paths` あり）か確認する。
3. 取得したJSON全体ではなく、依頼に関係する `paths` と `components.schemas` だけを要約して提示する。

## 確認・失敗時の扱い

- `404` の場合: リバースプロキシ配下のパス設定や、Swagger UI 側の `url` 指定を確認する。
- `401/403` の場合: 認証ヘッダや Cookie の要件を確認する。
EOF
