# Resolução Conjunta 16/2025 — Banking as a Service

Módulo integral **em rascunho** da edição das 81 regras modeladas na revisão
fixada do [LexFlow](https://github.com/DevComputaria/LexFlow), referenciando o
snapshot correspondente do [BACEN Navigator](https://github.com/DevComputaria/bacen-navigator).

## Cobertura e separação de responsabilidades

| Artefato | Quantidade | Escopo |
| --- | ---: | --- |
| Regras SBVR/BusinessRule | 81 | Todas as regras do catálogo, sem aprovação jurídica automática |
| Requisitos | 86 | 71 requisitos principais acionáveis (incluindo R16) + 15 cláusulas contratuais individualizadas do art. 8º, caput, I–XV |
| Termos e fatos | 6 | Quatro definições da resolução e vocabulário do piloto R16 já existente |
| Decisões DMN | 6 | R16, R18, R19, R54, R72 e R73, decidindo somente condições pontuais com entradas declaradas |
| Casos de decisão/Gherkin | 20 | Casos positivos, negativos e inconclusivos, sem executar código de aplicação |
| OpenQuestion | 10 | A-01 a A-10, todas bloqueantes e ligadas às regras LexFlow correspondentes |

Total: 189 artefatos draft e 20 cenários. Nenhum caso de teste é evidência de
produção. Dez regras contextuais (objeto, âmbito, definições, competência do
BCB e vigência) não têm requisito individual de software; o catálogo explica
o motivo específico de cada uma. As normas não são convertidas
indiscriminadamente em autorização, proibição operacional ou obrigação automatizada.

`regulatory-catalog.json` fixa identidade da resolução e das 81 regras, revisão,
SHA e os IDs dos artefatos locais. Cada regra está em `draft-modeled`,
`reviewStatus: pending`. `mappingKind` diferencia definição/escopo,
controle normativo e governança/transição. Regra com requisito de produto
aponta para os artefatos correspondentes. Referências de artigo e fragmento
são chaves semânticas deste módulo (não rotas HTTP); o locator fino original
continua no campo `article`; os requisitos apontam para os fragmentos semânticos mapeados em `structural-coverage.json`. Relações `related-to` apoiam navegação entre
dispositivos correlatos, sem declarar prova lógica de equivalência.

`article-coverage.json` documenta os 25 artigos, todos com regra de origem
referenciada, e explicita diferença textual no art. 25: o JSON estrutural
LexFlow contém metadados pós-vigência (rodapé e exposição de motivos), que
não são convertidos em obrigação. A contagem de artigos/81 regras não
constitui verificação exaustiva, independente, de todos os incisos,
alíneas, exceções, textos legais posteriores ou interpretações.

`structural-coverage.json` inventaria os 173 fragmentos textuais do JSON estrutural
fixado (caput, parágrafo, inciso, alínea e item). Há 60 fragmentos diretamente
vinculados a regra, 105 vinculados a regras agrupadas e 8 introdutórios de contexto
com subfragmentos explicitamente mapeados. Nenhum fragmento foi inferido só pelo
mesmo número de artigo; não se afirma equivalência textual, interpretação jurídica
ou cobertura de edição posterior. Os 15 incisos contratuais conservam o vínculo
R40 e seus requisitos específicos.

## Decisões delimitadas

| Regra | Condição modelada | Limite |
| --- | --- | --- |
| R16 | Titularidade das contas no escopo do inciso I | Recorte e evidência externos; preserva o piloto anterior |
| R18 | Extremo de pagamento pertinente ao cliente na prestadora | Entradas precisam ser previamente classificadas no inciso II |
| R19 | Cliente como devedor na operação de crédito contratada com a prestadora | Não decide elegibilidade de crédito |
| R54 | Acesso/fornecimento de informações do SCR em tarefas acessórias de crédito | Não detecta, por si só, origem de dados ou acesso real |
| R72 | Tipos de instituição vedados à atuação como prestadora | Tipo declarado e comprovado; outro tipo não equivale a aprovação |
| R73 | Tipos de instituição vedados em ambos os papéis | Papel e tipo sujeitos a comprovação prévia |

Os resultados `CONDICAO_ATENDIDA_NO_RECORTE` e
`SEM_VEDACAO_NESTE_RECORTE` não autorizam contratos BaaS. Ausência de evidência
não prova condição atendida. Nenhum limite de similaridade, risco, SLA,
critério de relevância ou regra de negócio adicional é inventado.
A tabela de decisão testa apenas os casos do modelo finito.

## Executar e revisar

Da raiz do PRD as a Code:

~~~sh
npm ci
npm run build
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 validate --strict
~~~

A validação não estrita passa. A estrita **deve falhar** enquanto 80 regras
narrativas ainda não têm formulação estruturada verificável e as 10
ambiguidades estão bloqueantes. Não relaxar o gate para promoção. Todas as
interpretações, critérios de aceite, exceções e evidências propostas devem
ser revisados por responsáveis regulatórios e de produto antes do uso real.
Consulte o [guia comum](../README.md) para verificar as fontes externas.
