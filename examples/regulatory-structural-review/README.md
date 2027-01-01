# REG-15 — estrutura composta e matriz residual no PRD as Code

Projeção cumulativa da [REG-15 LexFlow PR #23](https://github.com/DevComputaria/LexFlow/pull/23)
sobre a base PRD REG-14. Preserva todos os artefatos nativos históricos,
IDs, digests, o índice semântico e as duas revisões RC17.

Três sidecars YAML `NonExecutableRuleReference` (perfil próprio
`regulatory-structure/v1`, **fora de product/**) registram a estrutura dos
caputs RC16 art. 2 (remissão ao corpus), art. 19 (dois ramos proibitivos) e
art. 24 (dois ramos permissivos e obrigação procedimental distinta). Eles
vinculam as BusinessRule nativas e seus digests, sem criar fórmula artificial
nem confundir contexto, condição ou exceção com permissão.
Os três caputs permanecem sem fórmula.

A matriz residual por resolução conecta as 159 formulações parciais a
dispositivos e hashes de origem, artefatos nativos, questões, requisitos
diretos, cenários de modelo e workstreams. Relações de contexto legado
são explicitamente marcadas como não equivalência. A matriz não muda a
natureza dos 981 casos de decisão nem afirma aceite integral. Relações
normativas são preservadas (29 RC16, 24 RC17). Nenhuma regra foi promovida.

## Verificar

```sh
npm run structural:check
node examples/regulatory-structural-review/project.mjs --check ../LexFlow
```

`--generate ../LexFlow` exige a revisão Git fixada e só cria arquivos
ausentes ou confere existentes. `source/` contém revisão lock e os dois
exports exatos LexFlow; `rc-NN-2025` contém sidecars semânticos, matriz,
relações, relatório e lock por projeção. O verificador confere hashes
e equivalência com o modelo PRD REG-14 materializado e executa o verificador
cumulativo sem alterar produto, testando strict bloqueado. Os 141 requisitos
têm casos de modelo, não evidências de serviço. Nenhuma aprovação jurídica.

Os registros apontam ações remanescentes, não resultados: engenharia
do perfil lógico, revisão de escopo/temporal, fontes externas, evidência
e validação humana independente. As categorias se sobrepõem; não somar
contagens como se fossem fórmulas distintas.
