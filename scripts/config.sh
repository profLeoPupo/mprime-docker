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

echo ">>> Opening mprime configuration menu"
echo ">>> Use this to set your GIMPS username and preferences"
echo ">>> O servico sera parado durante a configuracao para nao disputar"
echo ">>> a pasta data/ com o processo em execucao, e religado ao final."

# Para o servico, configura num container descartavel com o mesmo volume
# e sobe o servico de novo. Evita dois mprime mexendo na mesma data/.
$DC stop mprime || true
$DC run --rm mprime ./mprime -m
$DC up -d
