# REG-25B — ReviewRecord de propostas RC16 e RC17

Consome o export LexFlow REG-25A fixado em commit imutável, com manifesto,
recibos e PROV-O preservados em `source/`. Os 27 itens são recomendações
técnicas publicadas nas issues [RC16 #24](https://github.com/DevComputaria/LexFlow/issues/24#issuecomment-8273821320)
e [RC17 #25](https://github.com/DevComputaria/LexFlow/issues/25#issuecomment-8287712126).
O piloto art. 6º com A03/A04 permanece intacto.

```sh
npm ci
npm run review:proposals:check
node examples/regulatory-review-proposals/import-reviews.mjs --materialize 16 /tmp/rc16-reg25
node examples/regulatory-review-proposals/import-reviews.mjs --materialize 17 /tmp/rc17-reg25
node dist/interfaces/cli/main.js -C /tmp/rc16-reg25 validate
node dist/interfaces/cli/main.js -C /tmp/rc16-reg25 validate --strict
```

O último comando **deve falhar**. A projeção REG-24 é materializada
sem alteração de fontes históricas, e dois ReviewRecords v1 novos
(um por comentário/resolução) são adicionados a overlays independentes.
São draft; não constituem Evidence. O importador confere os pins de
export, manifesto, grafo e recibos, revalida a forma a partir do corpo
exato e confere o digest canônico de cada OpenQuestion no modelo
compilado mais as referências diretas e os fragmentos. Com checkout
LexFlow que contenha o commit remoto fixado, use `--check /path/LexFlow`
para comparar bytes Git dos arquivos e catálogos; por padrão o check
valida o snapshot offline fixado. `--generate` cria apenas artefatos
ausentes, nunca substitui revisão existente.

O perfil nativo v1 mapeia a recomendação de encaminhamento
a `requer-revisao`, sem perda do formulário original arquivado.
O relatório de cada resolução discrimina relações explícitas da regra
à pergunta, correspondência exata de fragmento e Requirement ligado
ao fragmento ou governado pelas regras mapeadas. Isso representa
impacto candidato, não aceite material. Quando a issue não continha
referência direta (RC16-A01, RC17-A05/A06/A09), a correspondência de
fragmento fica identificada separadamente. Se nenhuma regra nativa
corresponde, o relatório sinaliza no-native-rule-found-review-required;
vínculos com requisitos não resolvem essa lacuna. Todos os alvos têm digest.
O PRD verifica que nenhuma regra, requisito, questão, formalização
ou ReviewRecord histórico mudou e que os casos de decisão existentes
continuam iguais. Nenhuma evidência operacional foi inventada.

As proposições A10/A11 de RC17 não liberam exceção nem vedação
automatizada: a composição depende de decisão jurídica. A08/A13
podem usar linha do tempo comum mas preservam marcos distintos.
Não ocorre verificação de competência humana, resolução automática de
OpenQuestion ou promoção do gate estrito. Novas versões de comentários
exigem revisão de pin e sobreposição independente.
