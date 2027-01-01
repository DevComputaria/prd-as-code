# REG-20 — NATIVE-02 / composição candidata nativa

[Issue #35](https://github.com/DevComputaria/prd-as-code/issues/35).
Duas novas `RuleFormalization` nativas, ainda draft: caput art. 6 RC16
(seis incisos) e caput art. 10 RC17 (dois incisos). Os quatro YAML
NATIVE-01 e os 984 artefatos anteriores mantêm os digests.

Cada ramo ancorado contém referência/digest do BusinessRule filho,
identidade de fonte e relação estrutural direta declarada. A projeção
verifica a relação contra `clauses.children`, `clauses.parent`,
`ruleCandidates.sourceFragment` e contexto da origem LexFlow fixada,
não a deduz da grafia do fragmento. `source-links.json` é a projeção
de fonte pinada usada offline; `--check ../LexFlow` compara o catálogo
Git real. O compilador local não autentica fonte externa, valida os
alvos, origem/modo, AST do filho e política de composição explícita.

- RC16: inciso I não possui exceção; II–V seguem exceção cumulativa
  do parágrafo único; VI tem exceção própria de nomenclatura. Não
  acrescenta o parágrafo único como sétimo ramo proibitivo.
- RC17: efetivação e comunicação permanecem separadas. A comparação
  com o filho inciso II revelou que o recorte REG17 não guardava
  explicitamente `F-EFETIVA-NOME`; a nova composição preserva a
  guarda original, sem sobrescrever o modelo e testes históricos.
  Não se reivindica paridade dos antigos casos sintéticos para esse
  ramo corrigido. Os prazos jurídicos e o parágrafo único ficam fora
  dos dois ramos de obrigação.

A análise estática normaliza nomes dos binders por posição lexical,
considera no máximo 12 átomos proposicionais por ramo, separa guarda,
exceção e asserção e marca quantificação/limites como inconclusivos.
Um escopo impossível na abstração não equivale a não incidência
jurídica; uma tautologia não é conformidade. Não se executam fatos,
prazos ou serviços. A representação permanece pendente.

## Verificar

```sh
npm run native:composition:check
node examples/regulatory-native-composition/project.mjs --check ../LexFlow
node examples/regulatory-native-composition/project.mjs --materialize 17 /tmp/rc17-native-02
node dist/interfaces/cli/main.js -C /tmp/rc17-native-02 validate
node dist/interfaces/cli/main.js -C /tmp/rc17-native-02 validate --strict
```

Geração `--generate ../LexFlow` exige catálogo fixado; locks por RC,
modos e hashes verificáveis. Os 988 digests anteriores, incluindo
quatro RFORM e dois ReviewRecord, e 981 casos de modelo preservados.
NATIVE-03 (avaliação factual open-world), NATIVE-04 (temporal e
vocabulário) e NATIVE-05 (migração revisada) permanecem pendentes.
Strict segue bloqueado, nenhuma promoção de regra.
