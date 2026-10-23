#!/usr/bin/env bash
# Atajos desde la raíz del workspace (repo meta eco-bogota-meta)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
case "${1:-app}" in
  app)   shift; exec "$ROOT/app/run.sh" "$@" ;;
  web)   shift; cd "$ROOT/web" && exec pnpm dev "$@" ;;
  api)   shift; cd "$ROOT/api" && exec pnpm run start:dev "$@" ;;
  *)
    echo "Uso: ./run.sh [app|web|api] [args...]"
    exit 1
    ;;
esac
