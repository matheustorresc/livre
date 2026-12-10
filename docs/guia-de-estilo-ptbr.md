# Guia de Estilo e Tradução (EN → PT-BR)

Diretrizes padrão para manter coerência, naturalidade e rigor literário nas traduções do projeto. Cada obra pode registrar exceções ou escolhas específicas em seu próprio arquivo `notas-e-decisoes.md`.

---

## 1. Princípio Geral

- **Fidelidade com naturalidade:** preservar o sentido, o ritmo, o registro e as nuances do texto em inglês, mas redigir em um **português do Brasil vivo e idiomático** — evitando calques do inglês ("traduquês").
- **Respeito à época sem pastiche artificial:** textos dos séculos XVIII ou XIX não devem soar como gíria contemporânea, mas também não precisam de português arcaico forçado. Busque um português culto, limpo e atemporal que reflita o registro do original (formal, coloquial, irônico, filosófico, poético).

---

## 2. Armadilhas Comuns do Inglês → PT-BR

- **Excesso de pronomes sujeitos:** em inglês o sujeito é obrigatório (*"He opened the door. He looked inside."*). Em português, omita quando óbvio (*"Abriu a porta e olhou lá dentro."*).
- **Voz passiva excessiva:** prefira voz ativa ou passiva sintética quando soar mais natural (*"It was said that..."* → *"Dizia-se que..."* / *"Contavam que..."*).
- **Advérbios em `-ly`:** evite empilhar advérbios em `-mente`; use locuções ou verbos mais expressivos (*"walked slowly"* → *"caminhou devagar"* ou *"arrastou os passos"*).
- **Falsos cognatos clássicos:** atenção a *actually* (na verdade), *eventually* (por fim), *pretend* (fingir), *sympathy* (compaixão/solidariedade), *sensible* (sensato), *novel* (romance), *gentleman* (cavalheiro), *peculiar* (singular/próprio), *awful* (em textos antigos, frequentemente "solene/aterrador/reverente", não "horrível").
- **Trocadilhos e provérbios:** priorize o efeito e o equivalente idiomático em PT-BR; se houver perda inevitável de um jogo de palavras importante, explique em nota de rodapé.

---

## 3. Pontuação e Diálogos

- **Diálogos em ficção:** adotar preferencialmente o **travessão (`—`)** no padrão editorial brasileiro:
  ```markdown
  — Não acredito nisso — disse ela, pousando a xícara. — E você também não deveria.
  ```
- **Aspas:** usar aspas duplas tipográficas (`“ ”`) ou retas convertidas automaticamente pelo Pandoc (`" "`) para citações diretas, títulos de textos curtos, ironia ou pensamentos breves.
- **Reticências e travessões internos:** usar `...` (sem espaço antes) e travessão com espaços (` — `) para incisos, mantendo consistência em toda a obra.

---

## 4. Nomes Próprios, Títulos e Unidades

- **Nomes de pessoas:** manter no original, exceto figuras históricas consagradas em português (ex.: *William the Conqueror* → *Guilherme, o Conquistador*; *Queen Victoria* → *Rainha Vitória*).
- **Topônimos:** usar a forma consagrada em português quando existir (*London* → *Londres*, *Thames* → *Tâmisa*, *Edinburgh* → *Edimburgo*); manter no original quando não houver exônimo consagrado.
- **Formas de tratamento:** avaliar por obra e registrar no `glossario.md` (ex.: manter *Mr./Mrs./Sir/Lord* para preservar cor local britânica, ou adaptar para *Sr./Sra./Lorde*). O importante é ser 100% consistente dentro da mesma obra.
- **Unidades de medida e moedas:** em ficção e textos históricos, manter *milhas, léguas, libras, xelins, guinéus* (com nota de rodapé na primeira ocorrência, se útil) em vez de converter para metros/reais no corpo do texto.
- **Estrangeirismos:** termos em francês, latim ou alemão já presentes no original em inglês devem ser mantidos em *itálico*, com tradução em nota de rodapé se não forem transparentes para o leitor brasileiro.

---

## 5. Notas de Tradução (N.T.)

- Usar sintaxe de nota de rodapé do Pandoc Markdown:
  ```markdown
  Texto principal com referência histórica.[^nt1]

  [^nt1]: Explicação breve e objetiva. *(N.T.)*
  ```
- Se o autor original também tiver notas de rodapé, diferenciá-las explicitamente: `*(N.A.)*` para Nota do Autor e `*(N.T.)*` para Nota do Tradutor.
- **Moderação:** explique apenas o que ajuda o leitor a compreender o texto (referências históricas, trocadilhos intraduzíveis, citações em latim/francês, unidades antigas). Evite notas excessivamente acadêmicas em obras de leitura fluida.

---

## 6. Convenções de Markdown (Para Pandoc)

- Um arquivo por capítulo em `traducoes/`, numerado (`01-...md`, `02-...md`).
- Título do capítulo sempre com `# Título do Capítulo` (nível 1).
- Subtítulos/seções com `##` ou `###`.
- Quebras de cena (asterismos): usar uma linha com `***` (ou linha separada com `* * *`).
- Epígrafes e cartas: usar bloco de citação (`>`).
- Poesia / versos citados: usar blocos de linha do Pandoc (`| `) para preservar quebras de linha:
  ```markdown
  | Primeiro verso do poema,
  | Segundo verso preservado.
  ```
