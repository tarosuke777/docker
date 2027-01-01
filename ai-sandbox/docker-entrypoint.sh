#!/bin/sh

# Docker Composeのシークレットを環境変数に展開
if [ -f /run/secrets/JENKINS_USER ]; then
    export JENKINS_USER=$(cat /run/secrets/JENKINS_USER)
    echo "export JENKINS_USER=\"\$(cat /run/secrets/JENKINS_USER)\"" >> /root/.bashrc
fi

if [ -f /run/secrets/JENKINS_API_TOKEN ]; then
    export JENKINS_API_TOKEN=$(cat /run/secrets/JENKINS_API_TOKEN)
    echo "export JENKINS_API_TOKEN=\"\$(cat /run/secrets/JENKINS_API_TOKEN)\"" >> /root/.bashrc
fi

# ローカル開発用 Valkey（パスワードなし）を起動
VALKEY_PORT="${VALKEY_PORT:-6379}"
mkdir -p /tmp/valkey-data
if ! valkey-cli -h 127.0.0.1 -p "$VALKEY_PORT" ping >/dev/null 2>&1; then
    LC_ALL=C.UTF-8 valkey-server \
        --bind 127.0.0.1 \
        --port "$VALKEY_PORT" \
        --dir /tmp/valkey-data \
        --save "" \
        --appendonly no \
        --daemonize yes \
        --pidfile /tmp/valkey-data/valkey.pid \
        --logfile /tmp/valkey-data/valkey.log
fi

# スキル配置（手動編集を優先するなら cp -n、イメージ更新を優先するなら cp -f）
if [ -r /usr/local/share/agent-skills/jenkins-build/SKILL.md ]; then
    mkdir -p /root/.agents/skills/jenkins-build
    cp -n /usr/local/share/agent-skills/jenkins-build/SKILL.md /root/.agents/skills/jenkins-build/SKILL.md 2>/dev/null || true
fi

# コンテナの本来のプロセス（CMDで指定されたもの）に処理を引き継ぐ
exec "$@"
