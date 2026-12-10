# Fluxo de Trabalho Editorial

Este documento descreve o pipeline completo para levar uma obra em inglês, do descobrimento até o EPUB/PDF pronto em português do Brasil.

---

## Fase 1 — Curadoria e Validação

1. **Selecionar obra candidata** (ver [fontes-de-textos.md](fontes-de-textos.md)).
2. **Validar domínio público no Brasil** e **confirmar ineditismo em PT-BR** (seguir [verificacao-legal-e-ineditismo.md](verificacao-legal-e-ineditismo.md)).
3. **Registrar no catálogo** ([../catalogo.md](../catalogo.md)) com status `Aprovada` (ou `Descartada` se encontrar tradução existente).

---

## Fase 2 — Preparação do Texto-Fonte

1. Criar o diretório da obra:
   ```bash
   ./scripts/nova-obra.sh sobrenome-titulo
   ```
2. Baixar o texto original mais limpo e fiel possível (preferir edições revisadas do Standard Ebooks, Project Gutenberg ou fac-símiles do Internet Archive) e salvar em `original/`.
3. **Higienizar e segmentar** o texto-fonte por capítulos (ou ensaios/atos), conferindo erros de OCR se vier de digitalização.
4. Preencher `metadados.yaml` com dados bibliográficos da edição-base (ano, editora original, URL da fonte).
5. Fazer uma **leitura diagnóstica** (ou mapeamento inicial) para identificar:
   - Tom, registro de época e voz narrativa;
   - Termos recorrentes, conceitos filosóficos/técnicos, personagens e lugares (iniciar `glossario.md`);
   - Referências históricas/culturais que podem exigir notas de tradução.

---

## Fase 3 — Tradução (Primeiro Rascunho)

1. Traduzir capítulo a capítulo em `traducoes/` (ex.: `01-capitulo-1.md`, `02-capitulo-2.md`), mantendo numeração com dois dígitos para ordenação automática na exportação.
2. Seguir o [guia-de-estilo-ptbr.md](guia-de-estilo-ptbr.md).
3. **Ao usar apoio de IA**:
   - Enviar sempre o glossário atualizado e as diretrizes de estilo junto com trechos curtos/médios (evitar capítulos gigantes de uma só vez para manter consistência).
   - Tratar a saída de IA como **rascunho bruto** — nunca como versão final.
4. Anotar dúvidas, trocadilhos, arcaísmos e escolhas importantes em `notas-e-decisoes.md`.
5. Atualizar `glossario.md` continuamente sempre que surgir um termo novo recorrente.

---

## Fase 4 — Revisão em 3 Passagens

Para atingir qualidade publicável em um projeto solo, divida a revisão em três camadas distintas:

1. **Passagem 1 — Cotejo (Fidelidade ao Original)**
   - Ler o texto traduzido lado a lado com o inglês.
   - Checar omissões de frases/parágrafos, falsos cognatos, nuances de sentido e consistência com o `glossario.md`.
2. **Passagem 2 — Fluência e Estilo em PT-BR (Sem olhar o inglês)**
   - Ler o texto em português de forma contínua (de preferência em voz alta ou em leitor de eBook/PDF).
   - Eliminar "traduquês" (calques sintáticos do inglês, excesso de pronomes sujeitos, voz passiva artificial, gerundismo).
   - Verificar ritmo dos diálogos e coesão do registro escolhido.
3. **Passagem 3 — Revisão Gramatical e Prova Final**
   - Ortografia (Acordo Ortográfico vigente), pontuação, aspas/travessões, itálicos em estrangeirismos e formatação das notas de rodapé.

---

## Fase 5 — Aparato Editorial e Exportação

1. Redigir elementos paratextuais (opcionais, mas recomendados):
   - **Nota do Tradutor** (explicando a edição-base escolhida e os critérios de tradução);
   - **Breve introdução ou nota biográfica** sobre o autor e o contexto da obra.
2. Conferir `metadados.yaml` (título em português, título original, autor, tradutor, licença, capa se houver).
3. Exportar os arquivos finais:
   ```bash
   ./scripts/exportar.sh obras/sobrenome-titulo
   ```
4. Inspecionar visualmente o EPUB (ex.: Calibre, Foliate ou Kindle Previewer) e o PDF em `saida/`.
5. Atualizar o status em [../catalogo.md](../catalogo.md) para `Publicada`.
