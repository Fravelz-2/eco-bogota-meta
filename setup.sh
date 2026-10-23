#!/usr/bin/env bash
# Clona subrepos e instala dependencias básicas
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

clone_if_missing() {
  local dir="$1"
  local url="$2"
  if [ -d "$dir/.git" ]; then
    echo "✓ $dir/ ya existe"
  else
    echo "→ Clonando $dir/ ..."
    git clone "$url" "$dir"
  fi
}

clone_if_missing app https://github.com/FraVelz/eco-bogota-app.git
clone_if_missing web https://github.com/FraVelz/eco-bogota-web.git
clone_if_missing api https://github.com/FraVelz/eco-bogota-api.git

install_if_needed() {
  local dir="$1"
  if [ -d "$dir/node_modules" ] || [ "$dir" = "app" ]; then
    echo "✓ $dir/ deps OK o Flutter (ejecuta flutter pub get en app/)"
  else
    echo "→ pnpm install en $dir/"
    (cd "$dir" && pnpm install)
  fi
}

install_if_needed api
install_if_needed web

if [ -d app/pubspec.yaml ] && command -v flutter >/dev/null 2>&1; then
  echo "→ flutter pub get en app/"
  (cd app && flutter pub get)
fi

if [ ! -f api/.env ] && [ -f api/.env.example ]; then
  cp api/.env.example api/.env
  echo "→ Creado api/.env desde .env.example"
fi

echo ""
echo "Workspace listo."
echo "  ./dev.sh       — API + web en local"
echo "  ./run.sh api   — solo API"
echo "  ./run.sh web   — solo web"
echo "  ./run.sh app   — Flutter"
