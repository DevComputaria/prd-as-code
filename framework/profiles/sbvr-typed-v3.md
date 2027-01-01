# Perfil sbvr-typed/v3 — representação e observação candidata

O kind nativo `RuleFormalization` (prefixo `RFORM-`) está implementado
para armazenar, resolver e validar representação candidata em
um produto PRD. Referencia um `BusinessRule` v2, parcial e pendente,
por ID e digest exato. **Não substitui a regra. A execução factual é
separada (NATIVE-03), não declara conformidade SBVR integral e não é
evidência operacional.**

## Contrato inicial

- Metadata exige status `draft`; review exige `pending`; claim é
  `candidate-factual-observation-only`, strict sempre bloqueado.
- `sourceIdentity` repete candidateId, revisão, locator e hash de texto
  do alvo. `canonicalCandidate` é a identidade semântica específica do
  catálogo; o importador confirma contra crosswalk fixado. O compilador
  checa identidade local e digest, não autentica fontes remotas.
- Ramos identificáveis com modalidade e fragmento do próprio alvo.
  Sem âncora explícita o ramo rejeita outra modalidade ou fragmento.
  NATIVE-02 permite âncora de filho (abaixo), sem inferência deôntica. Bindings locais e operadores recursivos
  `fact/all/any/not/implies/forall/exists` representam AST tipada.
  O compilador valida referências, papéis e escopo lexical, mas não
  avalia quantificadores em um domínio ou verdade factual; NATIVE-02
  acrescenta apenas análise proposicional estática local.
- O conjunto de fatos deve coincidir com o da regra histórica; não
  permite novas categorias, perda de predicados, questões ou limitações.
  Detecção de duplicata de fonte, alvo antigo e referências inválidas.
- ReviewRecord continua vinculado ao digest original de seus alvos.
  Evidence não pode promover uma RuleFormalization candidata.
  Validação não estrita aceita representação candidata válida;
  `RFORM_PENDING` impede `validate --strict` e aprovação/aplicação strict.
- O contrato inicial não interpreta prazo jurídico, declarações de
  exclusividade ou aplicabilidade material. NATIVE-04 acrescenta
  somente restrições sintéticas explícitas. Não há prova de equivalência
  nem inferência deontológica.

Veja [fixtures RC16/RC17](../../examples/regulatory-native-v3/README.md)
para quatro representações derivadas de recortes experimentais com
origem, IDs, digests e nomenclatura canônica. Os módulos v2 são preservados.

## NATIVE-02: composição e consistência estática

- Um ramo pode referenciar BusinessRule filho por ID/digest e identidade
  de origem exata, fragmento e catálogo versionado. A projeção regulatória
  valida a relação direta na estrutura de cláusulas do catálogo fixado;
  o compilador confere vínculos locais, não autentica externamente o catálogo.
- A fórmula ancorada deve preservar a AST do filho por levantamento
  lexical conservador (prefixo forall e exists finais sem uso em guardas);
  modalidades, questões e limitações do filho são preservadas. Não se
  calcula equivalência deôntica nem se deduz que todos os filhos sejam
  ramos executáveis.
- Consistência proposicional por ramo usa normalização alfa e até 12
  átomos independentes; guarda, exceção e afirmação separadas. Escopo
  impossível na abstração, contradição, tautologia e conflito modal
  potencial em forma idêntica são diagnósticos conservadores. Se há
  quantificadores locais ou limite excedido, a análise relevante é
  inconclusiva. Não é execução factual nem prova jurídica.
- Ver [composição RC16/RC17](../../examples/regulatory-native-composition/README.md).
  Mantém o formato e as quatro fixtures da NATIVE-01 intactos.

## NATIVE-03: observação factual open-world

O comando `prd observe <RFORM-ID> --describe` deriva o contrato de
snapshot da formalização compilada. `--snapshot <arquivo.json>`
avalia inventários explícitos, fatos T/F/U e quantificadores locais
pelo avaliador de referência. O snapshot sintético deve fixar o ID e
digest atual; um resultado factual é apenas uma observação, sem pass/fail
de compliance. Nenhum artifact ou Evidence é criado, strict não muda.
NATIVE-04 acrescenta as declarações sintéticas explícitas abaixo;
não suporta calendário jurídico nem inferência de exclusividade.
Veja [observação factual RC16/17](../../examples/regulatory-native-observation/README.md).

## NATIVE-04: exclusividade explícita e temporalidade sintética

- `exclusiveGroups` referencia fatos nativos de mesma assinatura,
  com fragmento de origem e justificativa. Somente T/T para a mesma
  vinculação viola a exclusividade declarada; U nunca vira F.
- `eventTypes` declara IDs de eventos sintéticos vinculados a FactType
  do alvo; tipos dos papéis são derivados. `temporalTests` exige
  referência documental exata do BusinessRule, PnD sem data final,
  política `synthetic-calendar-days-v1`, início/fim distintos e papéis
  correlacionados. `elapsedDays` aponta para essa declaração; admite-se
  apenas no recorte assertivo, não em guardas/exceções jurídicas.
- O evaluador usa datas ISO válidas, 90/91 testam diferença aritmética
  em dias; falta/reversão retorna U e duplicação é rejeitada.
  A existência de data não deduz verdade de FactType: observações
  factuais e temporais são entradas separadas. Não computa prazo
  jurídico, feriados, meses/anos ou tolerâncias.
- Ver [extensões sintéticas RC16/17](../../examples/regulatory-native-extensions/README.md).
  As declarações são candidatas, não aprovação legal.

Próxima etapa REG18: NATIVE-05 migração versionada
condicionada a evidências e revisão competente. Nenhuma etapa futura é
declarada implementada neste incremento.
