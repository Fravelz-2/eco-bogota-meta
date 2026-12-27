#!/usr/bin/env bash
# Levanta API + web en paralelo (requiere deps instaladas)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
WITH_POSTGRES=false

usage() {
  echo "Uso: $0 [--postgres]"
  echo "  --postgres  Levanta Postgres 16 con Docker antes de API/web"
}

while [ $# -gt 0 ]; do
  case "$1" in
    --postgres) WITH_POSTGRES=true ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Opción desconocida: $1"; usage; exit 1 ;;
  esac
  shift
done

if [ ! -d "$ROOT/api/node_modules" ]; then
  echo "→ Instala dependencias API: cd api && pnpm install"
  exit 1
fi
if [ ! -d "$ROOT/web/node_modules" ]; then
  echo "→ Instala dependencias web: cd web && pnpm install"
  exit 1
fi

if [ "$WITH_POSTGRES" = true ]; then
  if ! command -v docker >/dev/null 2>&1; then
    echo "→ Docker no disponible; instala Docker o omite --postgres"
    exit 1
  fi
  if ! grep -qx eco-bogota-postgres < <(docker ps --format '{{.Names}}'); then
    echo "→ Iniciando Postgres (eco-bogota-postgres)…"
    docker run -d --name eco-bogota-postgres \
      -e POSTGRES_USER=ecobogota \
      -e POSTGRES_PASSWORD=ecobogota \
      -e POSTGRES_DB=ecobogota \
      -p 5432:5432 \
      postgres:16 >/dev/null 2>&1 || docker start eco-bogota-postgres >/dev/null
  fi
  echo "→ Esperando Postgres…"
  for _ in $(seq 1 30); do
    if docker exec eco-bogota-postgres pg_isready -U ecobogota -d ecobogota >/dev/null 2>&1; then
      break
    fi
    sleep 1
  done
  echo "→ Postgres listo en localhost:5432"
  echo "→ Recuerda: ALLOW_LOCALHOST_DB=true y migraciones en api/"
fi

trap 'kill 0' EXIT

echo "→ API en http://localhost:3001"
(cd "$ROOT/api" && pnpm start:dev) &

echo "→ Web en http://localhost:3000"
(cd "$ROOT/web" && pnpm dev) &

wait
