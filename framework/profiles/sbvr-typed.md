# Perfil sbvr-typed/v2

REG-05: evolução aditiva de `sbvr-core/v1`. Subconjunto nativo inspirado em
[OMG SBVR 1.5](https://www.omg.org/spec/SBVR/1.5) e compatível, por adaptação,
com o perfil de intercâmbio `lexflow-sbvr-draft/v1` do LexFlow. Não é
certificação de conformidade OMG, XMI nem motor de decisão regulatória.

## Contrato

- Term e FactType aceitam `sbvr-typed/v2` com a mesma definição/leitura e
  papéis nomeados tipados por IDs Term. Podem ter `sourceIdentity` com
  sistema, identificador e commit fixado de origem. Referências usam IDs:
  designações iguais não unificam conceitos. O compilador rejeita identidades
  externas duplicadas no mesmo kind, versão e sistema.
- BusinessRule v2 declara modalidade `necessity|obligation|prohibition|permission`
  explicitamente, estado de revisão, aplicabilidade textual, marcadores
  temporais opcionais (lista vazia quando ausentes), e formulação opcional.
  A modalidade do cabeçalho e da formulação devem coincidir. Necessity
  (estrutural) não é obligation (deôntica).
- A variável é ligada a um conceito por `quantifiers`, em ordem, com
  `forall` ou `exists`. Cada fato exige exatamente seus papéis; tipos
  devem coincidir com os Term identificados, sem coerção ou inferência de
  subtipo. Variáveis livres, duplicadas ou não usadas são erro.
- `assertion`, `when` e `unless` usam a árvore tipada `fact` (factRef e
  bindings de papel para variável), `all`, `any`, `not`, `implies`.
  `when` e `unless` são condições de aplicabilidade e exceção da
  formulação, não permissões independentes. Guardas textuais/referências
  sem expressão estrutural são diagnosticadas como unsupported.
- `temporal` mantém relação minimum/maximum/deadline/periodicity/extension/
  effective, duração positiva ISO 8601 de anos/meses/dias (ou null), evento
  inicial/referência, data de calendário explícita (ou null), fragmento e
  nota. Não converte ano em dias nem calcula vencimentos legais. Um prazo
  móvel conserva o evento, não vira data absoluta inventada.
- `sourceIdentity` de BusinessRule pode fixar locator, sha256 do snapshot,
  hash do texto e commit Navigator. O compilador valida a forma e a
  unicidade, não consulta a fonte externa; verificação de fontes em REG-06.

## Exemplo

```yaml
apiVersion: prd.devcomputaria/v1alpha1
kind: BusinessRule
metadata:
  id: BR-TYPED-001
  title: Relação documentada
  status: draft
spec:
  profile: sbvr-typed/v2
  statement: Cada responsável precisa documentar um objeto no escopo.
  modality: obligation
  review:
    status: pending
    completeness: structured-draft
    limitations: []
    questionRefs: []
  applicability:
    conditionText: null
    conditionRefs: []
    exceptionRefs: []
  temporal: []
  formulation:
    modality: obligation
    quantifiers:
      - {kind: forall, variable: actor, conceptRef: TERM-ACTOR}
      - {kind: exists, variable: item, conceptRef: TERM-ITEM}
    assertion:
      op: fact
      factRef: FACT-DOCUMENT
      bindings: {responsavel: actor, objeto: item}
```

Declarar Term e FactType referenciados no mesmo produto. `--strict` falha
para o exemplo enquanto sua revisão estiver pendente.

## Consistência: garantias e limites

O compilador valida tipos, vínculos e fechamento das variáveis. Analisa a
abstração proposicional (cada fato com bindings normalizados é um átomo
booleano), exaustivamente até 12 átomos, considerando when e unless.
Detecta corpo contraditório em escopo aplicável, escopo abstratamente
inatingível e corpo constante/vácuo. Acima do limite reporta inconclusivo
em vez de aprovar. Não é prova satisfatibilidade de primeira ordem,
existência dos indivíduos, equivalência lógica no domínio jurídico ou
satisfação de obrigação real.

Para duas regras cujos quantificadores ordenados, tipos, corpo e guardas
são exatamente alfa-equivalentes (nomes de variáveis podem diferir; ordem
de all/any é normalizada), obrigação/necessidade versus proibição emite
diagnóstico de conflito potencial. Se ambas explicitamente revisadas,
erro; em modelos pendentes, aviso, enquanto o bloqueio de revisão impede
a aprovação strict. Não infere sobreposição de escopos diferentes ou
conflitos entre conjunções semanticamente equivalentes mas sintaticamente
distintas. Não assume que falta de registro significa falso.

## Gate de revisão

As regras importadas são draft: `review.status: pending`,
`completeness: structured-draft|partial|review-required`, limitações e
questões bloqueantes vinculadas. `validate --strict` rejeita revisão
pendente, fórmula ausente/parcial, condições/exceções não formalizadas e
questões abertas. Status active não pode contornar o gate.
Uma declaração de revisão requer revisor identificado explicitamente,
fórmula estruturada e ausência de limitações; o perfil não autentica
identidade nem confere aprovação jurídica. Não converter automaticamente
uma interpretação ou questão aberta em status reviewed. Nenhuma mudança
no perfil v1 ou no motor de decisão DMN.
