# Projeto Livre — Traduções Inéditas em Domínio Público (EN → PT-BR)

Projeto independente voltado à pesquisa, tradução, revisão e publicação em **português do Brasil** de obras originalmente escritas em **língua inglesa** que estejam em **domínio público** e que **nunca tenham sido traduzidas/publicadas no Brasil**.

## Objetivos

- Resgatar obras relevantes (ficção, ensaios, filosofia, história, ciência, poesia, teatro) ainda inéditas em PT-BR.
- Manter rigor editorial: verificação de domínio público, confirmação de ineditismo, glossário consistente, revisão crítica e notas de tradução.
- Produzir arquivos-fonte abertos em **Markdown**, exportáveis para **EPUB** e **PDF** (via Pandoc).

## Estrutura do Projeto

```text
livre/
├── README.md                          # Este arquivo
├── catalogo.md                        # Painel de controle das obras (triagem, tradução, publicação)
├── docs/
│   ├── fluxo-de-trabalho.md           # Etapas do pipeline editorial (da triagem ao eBook)
│   ├── verificacao-legal-e-ineditismo.md # Checklist de domínio público (BR/EUA/UK) e pesquisa de ineditismo
│   ├── guia-de-estilo-ptbr.md         # Padrões editoriais e escolhas de tradução para PT-BR
│   └── fontes-de-textos.md            # Repositórios confiáveis de obras em domínio público em inglês
├── templates/
│   └── obra-template/                 # Modelo pronto para iniciar qualquer nova obra
├── obras/                             # Diretório com as obras do projeto (uma pasta por obra)
└── scripts/
    ├── nova-obra.sh                   # Cria uma nova pasta de obra a partir do template
    └── exportar.sh                    # Compila os capítulos Markdown em EPUB e PDF via Pandoc
```

## Como Começar uma Nova Obra

1. **Pesquise e valide** a obra usando [docs/verificacao-legal-e-ineditismo.md](docs/verificacao-legal-e-ineditismo.md) e [docs/fontes-de-textos.md](docs/fontes-de-textos.md).
2. **Registre** a obra na tabela de [catalogo.md](catalogo.md).
3. **Crie o diretório da obra** com o script:
   ```bash
   ./scripts/nova-obra.sh autor-titulo-da-obra
   ```
4. **Siga o pipeline** em [docs/fluxo-de-trabalho.md](docs/fluxo-de-trabalho.md) e as normas em [docs/guia-de-estilo-ptbr.md](docs/guia-de-estilo-ptbr.md).
5. **Exporte para EPUB/PDF** quando finalizar:
   ```bash
   ./scripts/exportar.sh obras/autor-titulo-da-obra
   ```

## Direitos Autorais das Traduções

Embora as obras originais estejam em domínio público, **cada tradução gera novos direitos autorais** para o tradutor (Lei nº 9.610/1998, art. 7º, XI). Defina em `metadados.yaml` de cada obra a licença desejada (ex.: `CC BY-SA 4.0`, `CC0 / Domínio Público` ou `Todos os direitos reservados`).
