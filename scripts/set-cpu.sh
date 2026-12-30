#!/bin/bash
set -e

CORES="${1:-}"

# Aceita inteiro ou decimal positivo: 1, 2, 0.5, 1.5
if ! echo "$CORES" | grep -Eq '^[0-9]+(\.[0-9]+)?$' || [ "$CORES" = "0" ]; then
  echo "Usage: ./set-cpu.sh <number_of_cores>"
  echo "Exemplos: ./set-cpu.sh 1   ./set-cpu.sh 2   ./set-cpu.sh 0.5"
  exit 1
fi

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

echo ">>> Limiting mprime to $CORES CPU core(s)"

# Grava em .env para o limite sobreviver a recriacao do container e reboot.
# O docker-compose.yml le MPRIME_CPUS (padrao 1.0).
if [ -f .env ] && grep -q '^MPRIME_CPUS=' .env; then
  sed -i "s/^MPRIME_CPUS=.*/MPRIME_CPUS=$CORES/" .env
else
  echo "MPRIME_CPUS=$CORES" >> .env
fi

# Recria o container com o novo limite. O mprime retoma do checkpoint
# salvo em data/, sem perder o progresso da tarefa.
$DC up -d
