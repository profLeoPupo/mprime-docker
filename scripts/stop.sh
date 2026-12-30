#!/bin/bash
set -e

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$BASE_DIR"

# Docker Compose v2 (plugin, "docker compose") ou v1 ("docker-compose").
# Sem nenhum dos dois, avisa como instalar em vez de falhar seco.
if docker compose version >/dev/null 2>&1; then
  DC="docker compose"
elif command -v docker-compose >/dev/null 2>&1; then
  DC="docker-compose"
else
  echo ">>> Docker Compose nao encontrado."
  echo ">>> Instale com: sudo apt install docker-compose-v2"
  echo ">>> (ou o plugin oficial: sudo apt install docker-compose-plugin)"
  exit 1
fi

echo ">>> Stopping mprime container"
# 'stop' em vez de 'down': mantem o container criado e deixa claro que a
# parada foi manual. Com restart: unless-stopped, container parado a mao
# NAO volta sozinho no reboot; use start.sh para religar.
$DC stop
