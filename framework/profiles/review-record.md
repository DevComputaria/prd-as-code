# ReviewRecord — review-record/v1

Registro nativo de uma resposta de revisão. Não é `Evidence`, não
confere credencial jurídica e não altera a modalidade de uma regra.
No perfil v1 os registros são **exclusivamente draft**, enquanto
competência, aprovação jurídica e evidências operacionais não estiverem
verificadas. O compilador emite `REVIEW_RECORD_PENDING` (unsupported)
mesmo quando todos os campos e vínculos são válidos. `validate --strict`
falha; fechar uma issue ou aprovar um PR técnico não altera esse estado.

## Contrato

- `metadata.id` com prefixo REV; perfil `review-record/v1`. Identidade
  externa vincula repositório e commit LexFlow, export JSON e grafo
  PROV-O com SHA-256, issue, comentário, URL, ID/login de conta GitHub,
  timestamps UTC, hash de corpo/recibo e caminho do recibo.
- `sourceRevision` e `projectionSha256` identificam a versão PRD
  analisada. `source.recordId` vincula comentário e digest do corpo.
- `reviewKind`: technical-recommendation ou legal-draft-pending;
  papel/autoridade são declarações, não credenciais verificadas.
- `targets[]`: pelo menos um OpenQuestion, BusinessRule e Requirement,
  cada qual com ID, kind e digest canônico PRD. Os grafos derivam
  arestas `reviews-question`, `reviews-rule`, `reviews-requirement`.
  Digest desatualizado, alvo órfão, kind incorreto, repetição ou questão
  não bloqueante são erro. Todos os alvos OpenQuestion precisam de
  resposta explícita; respostas não podem sair do escopo.
- `answers[]`: ID, questionRef, conclusão/disposição, justificativa,
  condições, referências, requisitos de evidência e pontos em aberto.
  Conclusões técnicas e minutas jurídicas possuem domínios separados.
  Requisitos de evidência não são evidências coletadas.
- `competence: not-verified`, `legalApproval: not-granted`,
  `operationalEvidence: not-collected`, `strictGate: blocked`.
  Não alterar esses valores no perfil v1.

O compiler verifica formato, referência e digest **local**. Não consulta
GitHub, não autentica produtor e não prova equivalência jurídica.
A integridade das fontes externas e a projeção determinística são
verificadas pelo adaptador do piloto, descrito em
[examples/regulatory-review](../../examples/regulatory-review/README.md).

A partir de REG-25, [o importador de propostas RC16/RC17](../../examples/regulatory-review-proposals/README.md)
também consome o formulário versionado de revisão geral (27 respostas),
mantendo os dois registros históricos do piloto RC17 art. 6º intactos.
O mesmo perfil v1 não promove respostas a aprovação. O formulário
original e o vínculo por pergunta/digest permanecem disponíveis no
export e no relatório de impacto. Uma referência candidata a regra ou
requisito não demonstra que o alvo foi materialmente validado.
