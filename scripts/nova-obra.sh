#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Uso: ./scripts/nova-obra.sh <slug-da-obra>"
  echo "Exemplo: ./scripts/nova-obra.sh vernon-lee-hauntings"
  exit 1
fi

SLUG="$1"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE_DIR="$ROOT_DIR/templates/obra-template"
TARGET_DIR="$ROOT_DIR/obras/$SLUG"

if [ -e "$TARGET_DIR" ]; then
  echo "Erro: o diretório '$TARGET_DIR' já existe."
  exit 1
fi

cp -r "$TEMPLATE_DIR" "$TARGET_DIR"
echo "Nova obra criada em: $TARGET_DIR"
echo "Próximos passos:"
echo "  1. Preencha $TARGET_DIR/metadados.yaml e $TARGET_DIR/notas-e-decisoes.md"
echo "  2. Salve o texto original em $TARGET_DIR/original/"
echo "  3. Registre a obra em $ROOT_DIR/catalogo.md"
