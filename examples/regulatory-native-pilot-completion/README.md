# REG-23 — migração dos 17 pilotos para o perfil nativo candidato

[Issue #41](https://github.com/DevComputaria/prd-as-code/issues/41).
Os registros `RuleFormalization` de laboratório estão agora
representados no perfil nativo `sbvr-typed/v3`, sem substituir os
BusinessRule originais. São registros pendentes e executáveis apenas
como observações sintéticas.

## Novos candidatos

| RC | Dispositivo | Recorte |
|---|---|---|
| 16 | art.4 §1 | escopos locais dos incisos |
| 16 | art.6 II/V | exceções restritas e modalidades independentes |
| 16 | art.10 §3 | sigilo, acesso e fornecimento de dados separados |
| 16 | art.20 caput | destinos BCB e sítio eletrônico separados |
| 17 | arts.3/5 | ausência comprovada de autorização, não silêncio |
| 17 | art.9 §1 | uma testemunha de plano, domínio completo/incompleto |
| 17 | art.9 §2 I | testemunha comum de conteúdo, sem combinar objetos distintos |

Cada novo RFORM deriva do modelo REG16/17 bloqueado, com correspondência
exata de Term/FactType, AST, guardas, exceções, modalidade do alvo, digest,
localizador, hash de fonte, limitações e perguntas. Ramo sem prova de
relação a filho conserva o fragmento próprio do alvo. Não se inventa
proveniência ou composição jurídica.

## Resultado cumulativo

| RC | RFORM anteriores | Novos | RFORM totais | Paridade histórica | Casos corrigidos | Execuções nativas | Observações |
|---|---:|---:|---:|---:|---:|---:|---:|
| 16 | 4 | 5 | 9 | 45/45 | 0 | 45 | 95 |
| 17 | 4 | 4 | 8 | 35/40 | 8 | 43 | 51 |
| Total | 8 | 9 | 17 | 80/85 | 8 | 88 | 146 |

Uma das 88 execuções é uma rejeição esperada de observações mutuamente
contraditórias. 45 casos dos nove novos modelos reexecutados; 43 casos
nativos anteriores também reexecutados. A não paridade explícita de cinco
casos antigos do caput art.10 RC17 decorre da guarda de efetivação
restaurada na REG20. Não se apaga o histórico: os oito cenários corrigidos
são independentes. Os 992 digests anteriores (984 históricos e oito
RFORM), dois ReviewRecord, 981 decisões históricas e 85 casos
experimentais permanecem intactos.

## Uso

```sh
npm run native:pilot-completion:check
node examples/regulatory-native-pilot-completion/project.mjs --check ../LexFlow
node examples/regulatory-native-pilot-completion/project.mjs --materialize 17 /tmp/rc17-pilots
node dist/interfaces/cli/main.js -C /tmp/rc17-pilots list
node dist/interfaces/cli/main.js -C /tmp/rc17-pilots observe <RFORM-ID> --snapshot <arquivo.json>
node dist/interfaces/cli/main.js -C /tmp/rc17-pilots validate --strict
```

Os relatórios por resolução têm snapshots exemplos com ID/digest
fixados, todas as expectativas e resultados dos novos casos. A
verificação offline usa locks fixos e artefatos nativos, a externa
compara fonte LexFlow fixada. O strict permanece intencionalmente
bloqueado e o produto v2/digests históricos não são alterados.

## Pendências reais

17 RFORM são representações candidatas, não 17 regras normativas
aprovadas. Das 94 regras com rótulo de engenharia de perfil, 14 têm
recortes nativos (3 dos 17 pilotos não têm o rótulo), 23 têm
possibilidades de novos recortes técnicos, 6 exigem construção adicional
de perfil, 9 dependem de fonte externa/humana, 33 exigem representação
estrutural/documental e 9 foram adiadas na triagem inicial. Esses
números descrevem a disposição REG18, não aprovação. As 159 fórmulas
BusinessRule v2 continuam parciais, três caputs sem fórmula são
estruturais, e há 29 ambiguidades abertas. As ações de escopo, revisão
jurídica, evidências, temporalidade e fontes externas se sobrepõem.

NATIVE-05 exige revisão competente rastreável, versão/digest do alvo,
resolução da questão aplicável, critérios de aceitação integral,
evidência real do serviço e aprovação independente. Uma nova
formalização não promove automaticamente a regra nem substitui
parecer, validação da incidência ou cálculo jurídico de prazos.
