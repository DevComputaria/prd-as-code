# REG-18 — qualificação e evolução do perfil SBVR

[Issue #31](https://github.com/DevComputaria/prd-as-code/issues/31).
Fechamento da triagem dos 94 candidatos com etiqueta de engenharia de
perfil na matriz REG15 (84 RC16/10 RC17); não é a conclusão das regras
parciais. O contrato de arquitetura nativa é uma proposta versionada,
não uma capacidade do produto já entregue.

## Inventário

- 14 candidatos já têm recortes experimentais: 9 RC16 e 5 RC17.
- 9 foram adiados após seleção REG17: 4 RC16 e 5 RC17.
- 71 RC16 ainda não selecionados foram qualificados neste incremento.

Das 71 novas qualificações: 23 recortes técnicos, 6 dependentes de
extensão do perfil, 9 bloqueados por fonte externa/revisão humana e 33
recortes estrutural/documental. Estes 33 já têm formulação parcial;
não são os três caputs sem fórmula da REG15. Vínculos e cláusulas podem
ser observados como fatos documentais, sem tomar a observação como
cumprimento ou execução de obrigação.

As qualificações em `rc16-pending-review.json` registram impedimentos,
ações de engenharia e critérios de teste específicos. O relatório
derivado preserva o ID canônico, digest do BusinessRule, dispositivo,
hash do texto, limitações, questões e ações originais. As disposições
não são rótulos de aprovação:

* `technical-slice`: há recorte factual tecnicamente possível sem concluir
  interpretação ou conformidade.
* `profile-extension-required`: requer construção semântica, tipos/fatos
  ou mecanismo que ainda não existe no perfil usado.
* `external-or-human-blocked`: criação de recorte adicional útil exige
  esclarecer origem, interpretação, dado ou escopo.
* `structural-only-slice`: a representação útil é vínculo/contexto
  normativo; não deve ser convertida em obrigação executável.
* `deferred-existing-reason`, `experiment-existing-slice`:
  disposição anterior REG16/17 mantida, não uma segunda revisão.

## Evolução nativa

A proposta `native-contract.json` separa cinco estágios de implementação:
artefato aditivo de formalização, AST com binders e ramos, avaliação
factual open-world, tempo/vocabulário e migração seletiva. O plano RC17
exemplifica limitações e testes por dispositivo.

O desenho proposto referencia BusinessRule existente por ID e digest;
não sobrescreve o perfil v2 nem altera digests de alvos ReviewRecord.
A nova formalização é candidata e continua pendente. Um eventual
artefato do perfil novo terá versão e identidade próprias. Só após
revisão independente, evidência e testes de aceite material poderá ser
proposta substituição versionada do BusinessRule. Evidências e revisões
antigas continuam históricas e não se tornam aprovação do novo digest.

O evaluador de referência não é um solucionador de lógica deôntica:
`T/F/U` descreve fatos sob inventário explícito, uma exceção comprovada
não concede permissão, e nenhum prazo sintético determina vencimento
jurídico. A capacidade nativa proposta precisa de implementação e
testes, sem alterar `framework/capabilities.json` prematuramente.

## Verificação

```sh
npm run profile:roadmap:check
node examples/regulatory-profile-roadmap/project.mjs --check ../LexFlow
npm test
```

`--generate ../LexFlow` materializa relatórios/locks e exige a revisão
Git fixada. São comparados os locks REG15/REG17, conjuntos exatos de
candidatos, identidade, digest, limitações e questões. Testes de mutação
rejeitam duplicação, omissão, revisão extra, disposição inválida,
divergência de questão e promoção fictícia.

A base permanece 197/200 fórmulas tipadas (38 structured-draft, 159
partial), três caputs sem fórmula, 29 questões abertas, 981 casos de
modelo direto e 85 sintéticos experimentais. Nenhum caso de modelo
equivale à execução de um serviço ou comprovação de aceite integral.
O gate estrito continua bloqueado.
