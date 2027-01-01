# Perfil sbvr-typed/v3 — NATIVE-01: representação candidata

O kind nativo `RuleFormalization` (prefixo `RFORM-`) está implementado
somente para armazenar, resolver e validar representação candidata em
um produto PRD. Referencia um `BusinessRule` v2, parcial e pendente,
por ID e digest exato. **Não substitui a regra, não executa a fórmula,
não declara conformidade SBVR integral e não é evidência operacional.**

## Contrato inicial

- Metadata exige status `draft`; review exige `pending`; claim é
  `candidate-factual-observation-only`, strict sempre bloqueado.
- `sourceIdentity` repete candidateId, revisão, locator e hash de texto
  do alvo. `canonicalCandidate` é a identidade semântica específica do
  catálogo; o importador confirma contra crosswalk fixado. O compilador
  checa identidade local e digest, não autentica fontes remotas.
- Ramos identificáveis com modalidade e fragmento do próprio alvo.
  NATIVE-01 rejeita outra modalidade ou fragmento, sem tentar composição
  entre dispositivos distintos. Bindings locais e operadores recursivos
  `fact/all/any/not/implies/forall/exists` representam AST tipada.
  O compilador valida referências, papéis e escopo lexical, mas não
  avalia quantificadores em um domínio, guardas, exceções ou verdade.
- O conjunto de fatos deve coincidir com o da regra histórica; não
  permite novas categorias, perda de predicados, questões ou limitações.
  Detecção de duplicata de fonte, alvo antigo e referências inválidas.
- ReviewRecord continua vinculado ao digest original de seus alvos.
  Evidence não pode promover uma RuleFormalization candidata.
  Validação não estrita aceita representação candidata válida;
  `RFORM_PENDING` impede `validate --strict` e aprovação/aplicação strict.
- Não inclui política temporal ou cálculo de datas, exclusividade de
  predicados, validação material de aplicabilidade, prova de equivalência,
  inferência deontológica ou avaliação factual nativa.

Veja [fixtures RC16/RC17](../../examples/regulatory-native-v3/README.md)
para quatro representações derivadas de recortes experimentais com
origem, IDs, digests e nomenclatura canônica. Os módulos v2 são preservados.

Próximas etapas REG18: NATIVE-02 composição com escopo por ramo e
diagnósticos de consistência; NATIVE-03 observação T/F/U sobre inventário
explícito; NATIVE-04 tempo/vocabulário; NATIVE-05 migração versionada
condicionada a evidências e revisão competente. Nenhuma etapa futura é
declarada implementada neste incremento.
