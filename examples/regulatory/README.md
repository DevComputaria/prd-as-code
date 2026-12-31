# Exemplos regulatórios: BACEN Navigator → LexFlow → PRD as a Code

Ponto de partida independente por resolução, não uma implementação de conformidade
regulatória ou um importador de normas. As duas referências normativas vêm do
[BACEN Navigator](https://github.com/DevComputaria/bacen-navigator); as regras e
ambiguidades de origem vêm do [LexFlow](https://github.com/DevComputaria/LexFlow).

| Produto de exemplo | Catálogo de origem | Recorte modelado | Estado |
| --- | ---: | --- | --- |
| [RC 16/2025](rc-16-2025/README.md) | 81 regras | R16, art. 4º, § 2º (titularidade) | Draft; validação estrita do recorte |
| [RC 17/2025](rc-17-2025/README.md) | 36 regras | R03, art. 3º, caput (nomenclatura) | Draft; A-02 bloqueia aprovação |

Cada pasta tem perfil de produto independente (`intent.config.yaml`), catálogo
`regulatory-catalog.json` e artefatos YAML/Gherkin em `product/`.
O catálogo é um **inventário de referências**: inclui as 117 regras de origem,
mas só duas possuem artefatos PRD neste piloto. O estado `not-modeled` é
backlog, não conformidade, falha ou regra aprovada. Não foram copiados os textos
integrais nem promovidas regras automaticamente.

O catálogo está fora de `product/`: não modifica a linguagem PRD. Identifica
o ato por emissor, tipo, número e data, fixa o commit do Navigator e seu blob
Git, bem como o commit do LexFlow e o SHA-256 dos bytes de cada YAML. Os
`externalRefs` dos requisitos são ponteiros semânticos; o fragmento do artigo
é uma convenção deste exemplo, não uma rota HTTP nem um resolvedor já nativo.
Uma mudança de versão exige novo cruzamento e revisão, não atualização silenciosa.

## Executar

Na raiz deste repositório, com Node.js 22+:

```sh
npm ci
npm run check
npm test
npm run build
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 validate --strict
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 impact BR-RC16-R16
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 graph --format mermaid
```

A validação estrita de RC 17 **deve falhar** por `NARRATIVE_RULE` e
`OPEN_QUESTION`, enquanto as verificações estruturais e os casos da decisão
de triagem devem passar. Não enfraqueça o gate para ocultar esses diagnósticos.
A aprovação regulatória requer explicitar o escopo e as exceções, resolver A-02,
formalizar apenas o que é verificável e revisar o resultado. O PRD não executa
os passos Gherkin nem autentica revisores; os casos verificam o modelo finito,
não a aplicação. Não há evidência de produção nem execução de conformidade.

## Verificar as referências externas

Com os dois repositórios de origem clonados e os commits fixados acessíveis:

```sh
node examples/regulatory/verify-sources.mjs /caminho/bacen-navigator /caminho/LexFlow
```

O script lê os objetos Git nos commits fixados; não usa `main` flutuante,
não escreve nos repositórios e não consulta a rede por conta própria. A
verificação confere o catálogo/identidades/bytes e não atesta interpretação
jurídica. Para atualizar as fontes, revise o diff e mantenha as versões antigas
disponíveis. Os testes locais de PRD continuam independentes da rede.

## Próxima etapa

Adicionar um adaptador documentado de descoberta de alterações, resolvendo
identidades por ato e fragmento, e propostas revisáveis no PRD. Cada regra
adicional exige análise de aplicabilidade, exceções, requisito(s), decisão ou
processo quando cabível, critérios de aceite e evidência independente. Não
inferir que uma regra ausente no catálogo esteja revogada ou não aplicável.
