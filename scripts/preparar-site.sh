#!/usr/bin/env bash
# Monta site-src/ com os contos já revisados, para o MkDocs publicar.
# Para publicar um novo conto, adicione-o à lista PUBLICADOS e ao nav do mkdocs.yml.
set -euo pipefail
cd "$(dirname "$0")/.."

OBRA="obras/edward-page-mitchell-contos"
PUBLICADOS=(
  00-nota-do-tradutor.md
  01-o-relogio-que-andava-para-tras.md
)

rm -rf site-src
mkdir -p site-src/contos site-src/downloads
for f in "${PUBLICADOS[@]}"; do
  cp "$OBRA/traducoes/$f" "site-src/contos/$f"
done
cp "$OBRA"/saida/*.epub site-src/downloads/ 2>/dev/null || true
cp "$OBRA"/saida/*.pdf site-src/downloads/ 2>/dev/null || true

cat > site-src/index.md <<'MD'
# O Relógio que Andava para Trás e Outros Contos

**Edward Page Mitchell** (1852–1927) — *Contos pioneiros de ficção científica (1877–1881)*

Tradução inédita para o português do Brasil. Os textos originais estão em domínio público.

## Contos

- [Nota do Tradutor](contos/00-nota-do-tradutor.md)
- [O Relógio que Andava para Trás](contos/01-o-relogio-que-andava-para-tras.md)

*Os demais contos serão publicados à medida que forem revisados.*

## Downloads

- [EPUB (versão preliminar)](downloads/edward-page-mitchell-contos.epub)

## Licença

Tradução licenciada sob [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.pt-br).
Texto-fonte: *The New York Sun*, via [Project Gutenberg Australia](https://gutenberg.net.au/ebooks06/0602521h.html).
MD
echo "site-src/ pronto."
