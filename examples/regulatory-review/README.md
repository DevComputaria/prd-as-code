# REG-10 — ReviewRecord no PRD as Code

Integração aditiva com os registros reais de revisão do LexFlow, no
recorte RC17 art. 6. A fonte autoritativa permanece no LexFlow e as
issues originais permanecem abertas. O snapshot de entrada somente leitura
em `rc17-art6/source/lexflow-reviews.json` é byte a byte a exportação do
merge LexFlow `bd8e1705b36ccbce3bf8df4175c307e0b27b0a4d`, ancorada no
adaptador. Não é uma segunda fonte editável. O grafo externo PROV-O é
referenciado por commit, caminho e SHA-256; não é copiado para cá.

A projeção histórica `examples/regulatory-v2/rc-17-2025` é imutável,
pinada pelo SHA-256 do lock. O overlay materializa uma **nova** workspace
que contém o produto histórico e os dois ReviewRecord YAML de
`rc17-art6/review-records/`, sem copiar centenas de arquivos no Git.
Cada registro vincula por ID/kind/digest 2 OpenQuestion, 3 BusinessRule
tipadas e 3 Requirement. São 220 artefatos (218 + 2) e 10 casos históricos
do RC17, não novos testes de sistema. Os dois módulos históricos e
os 29 bloqueios de revisão permanecem intactos.

## Uso

```sh
npm ci
npm run build
npm run review:check
# Conferência externa contra os objetos Git fixados:
node examples/regulatory-review/import-reviews.mjs --check ../LexFlow
# Gerar uma workspace nova para o CLI nativo:
node examples/regulatory-review/import-reviews.mjs --materialize /tmp/rc17-review-overlay
node dist/interfaces/cli/main.js -C /tmp/rc17-review-overlay list
node dist/interfaces/cli/main.js -C /tmp/rc17-review-overlay validate
node dist/interfaces/cli/main.js -C /tmp/rc17-review-overlay test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C /tmp/rc17-review-overlay validate --strict
```

Último comando falha intencionalmente. A revalidação offline compara
snapshot ancorado, lock, hashes e artefatos gerados byte a byte.
Com checkout LexFlow, valida também o hash do grafo JSON-LD, os recibos
GitHub, corpo, conta, datas, formulário YAML e vínculo PROV-O da submissão.
O export fixado é lido via `git show` no commit, não HEAD móvel.
`externalSources: offline-pinned-export-only` não significa que o
repositório externo foi consultado durante aquela execução.

O gerador `--generate LEXFLOW_CHECKOUT` exige os blobs fixados,
não sobrescreve versão existente e verifica os novos registros.
Um novo comentário ou alteração de corpo é uma **nova revisão**:
novos IDs/recibos/hash e novo PR de importação. Não apagar o índice
anterior; adicionar nova projeção versionada. O perfil v1 não apoia
aprovação jurídica formal. Para refletir uma futura revisão autorizada,
um perfil posterior precisará de autenticação/competência explícita
e regras de resolução independente, sem inferir aprovação por nome, PR
ou fechamento de issue.

## Resultado

- Comentário #12/8262365187: recomendação técnica A/A.
- Comentário #13/8262589564: minuta com 4 conclusões condicionais e
  2 inconclusivas.
- Nenhuma conclusão jurídica concedida ou evidência operacional
  coletada. Links de revisão não equivalem a execução de teste.
