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

# コンテナの本来のプロセス（CMDで指定されたもの）に処理を引き継ぐ
exec "$@"