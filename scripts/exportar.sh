#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Uso: ./scripts/exportar.sh <caminho-da-obra> [epub|pdf|ambos]"
  echo "Exemplo: ./scripts/exportar.sh obras/vernon-lee-hauntings ambos"
  exit 1
fi

OBRA_DIR="$1"
FORMATO="${2:-ambos}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CSS_FILE="$ROOT_DIR/templates/epub.css"

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Erro: 'pandoc' não encontrado no PATH."
  echo "Instale o Pandoc para exportar (ex.: sudo apt install pandoc / sudo pacman -S pandoc)."
  exit 1
fi

if [ ! -d "$OBRA_DIR" ]; then
  echo "Erro: diretório da obra não encontrado: $OBRA_DIR"
  exit 1
fi

METADADOS="$OBRA_DIR/metadados.yaml"
TRADUCOES_DIR="$OBRA_DIR/traducoes"
SAIDA_DIR="$OBRA_DIR/saida"
SLUG="$(basename "$OBRA_DIR")"

if [ ! -f "$METADADOS" ]; then
  echo "Erro: arquivo metadados.yaml não encontrado em $OBRA_DIR"
  exit 1
fi

shopt -s nullglob
CAPITULOS=("$TRADUCOES_DIR"/*.md)
shopt -u nullglob

if [ ${#CAPITULOS[@]} -eq 0 ]; then
  echo "Erro: nenhum arquivo .md encontrado em $TRADUCOES_DIR"
  exit 1
fi

mkdir -p "$SAIDA_DIR"

exportar_epub() {
  local out_file="$SAIDA_DIR/${SLUG}.epub"
  echo "Gerando EPUB: $out_file"
  pandoc \
    --metadata-file="$METADADOS" \
    --css="$CSS_FILE" \
    --toc \
    --split-level=1 \
    -o "$out_file" \
    "${CAPITULOS[@]}"
  echo "EPUB gerado com sucesso."
}

exportar_pdf() {
  local out_file="$SAIDA_DIR/${SLUG}.pdf"
  local pdf_engine=""

  if command -v xelatex >/dev/null 2>&1; then
    pdf_engine="xelatex"
  elif command -v lualatex >/dev/null 2>&1; then
    pdf_engine="lualatex"
  elif command -v weasyprint >/dev/null 2>&1; then
    pdf_engine="weasyprint"
  elif command -v pdflatex >/dev/null 2>&1; then
    pdf_engine="pdflatex"
  else
    echo "Aviso: nenhum motor de PDF encontrado (xelatex, lualatex, weasyprint ou pdflatex)."
    echo "Instale um deles (ex.: texlive-xetex ou weasyprint) para gerar PDF."
    return 1
  fi

  echo "Gerando PDF ($pdf_engine): $out_file"
  if [ "$pdf_engine" = "weasyprint" ]; then
    pandoc \
      --metadata-file="$METADADOS" \
      --pdf-engine=weasyprint \
      --css="$CSS_FILE" \
      --toc \
      -o "$out_file" \
      "${CAPITULOS[@]}" && echo "PDF gerado com sucesso."
  else
    pandoc \
      --metadata-file="$METADADOS" \
      --pdf-engine="$pdf_engine" \
      --toc \
      -V documentclass=book \
      -V papersize=a5 \
      -V geometry:margin=2cm \
      -V fontsize=11pt \
      -V lang=pt-BR \
      -o "$out_file" \
      "${CAPITULOS[@]}" && echo "PDF gerado com sucesso."
  fi
}

case "$FORMATO" in
  epub)
    exportar_epub
    ;;
  pdf)
    exportar_pdf
    ;;
  ambos)
    exportar_epub
    exportar_pdf || true
    ;;
  *)
    echo "Formato inválido: '$FORMATO'. Use: epub, pdf ou ambos."
    exit 1
    ;;
esac
