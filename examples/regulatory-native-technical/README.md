# REG-24 / RC16 — recortes técnicos qualificados

[Issue #43](https://github.com/DevComputaria/prd-as-code/issues/43).
A REG18 registrou 23 candidatos RC16 como `technical-slice`. O lote
avalia esse conjunto exato e, quando a representação é viável com o
vocabulário existente, cria `RuleFormalization` candidatas nativas e
casos factuais sintéticos com expectativas específicas.

Resultado: 23/23 recortes viáveis, sem novos bloqueios de representação.
São 46 ramos, 109 novos casos sintéticos, mais 88 casos anteriores
reexecutados: 197 execuções nativas, 381 observações e 1 rejeição
esperada. 40 RFORM candidatas (32 RC16/8 RC17), 37 dos 94 candidatos
com rótulo de engenharia de perfil e 3 pilotos fora do rótulo.

Os modelos de `rc16-a.json` e `rc16-b.json` são curados por dispositivo.
A projeção exige os mesmos fatos e tipos do catálogo LexFlow REG12,
digest do BusinessRule e questões/limitações REG18; não cria fatos
externos ou novos limiares decisórios. Ramos locais separam condições,
atores e dimensões independentes quando sustentados pelo texto.
Referências de origem usam o próprio fragmento do alvo, não uma
relação normativa filho inferida. As submissões continuam draft.

A matriz `residual-coverage.json` por resolução cruza todos os 159
BusinessRule parciais com RFORM/digest e quantidade de casos, ou
ausência explícita de recorte nativo (126 RC16: 32 com/94 sem; 33 RC17:
8 com/25 sem). Preserva disposições REG18, ações, fontes, limitações
e perguntas. A matriz é inventário rastreável, não conformidade.

Os casos exercitam T/F/U e escopo/independência aplicável, incluindo
categorias de risco, diligência e segurança, cláusula contratual,
responsabilidade e documentação. Fatos como garantia, existência
de controles, aprovação formal e avaliação da diligência são
observações sintéticas; não provam efetividade, qualidade, atendimento
de obrigação nem definem SLO, tecnologia, calendário ou métrica.

## Verificação

```sh
npm run native:technical:check
node examples/regulatory-native-technical/project.mjs --check ../LexFlow
node examples/regulatory-native-technical/project.mjs --materialize 16 /tmp/rc16-technical
node dist/interfaces/cli/main.js -C /tmp/rc16-technical list
node dist/interfaces/cli/main.js -C /tmp/rc16-technical observe <RFORM-ID> --snapshot <json>
```

`--generate ../LexFlow` requer catalogação Git fixada. Os relatórios
por resolução incluem a disposição REG18, critério, melhoria, snapshot,
expectativas e observações efetivamente executadas. A representação
e a execução são adicionais: mantêm os IDs/digests, dois ReviewRecord,
88 casos nativos REG23 e 981 casos de decisões históricas. O gate
strict continua bloqueado.

## Limite de encerramento

Os 23 são recortes viáveis avaliados, não normas integralmente
formalizadas nem aprovadas. Permanecem as 159 BusinessRule *partial*,
3 caputs sem fórmula e 29 questões. Das 94 regras perfil-engineering,
os outros 57 itens da triagem REG18 incluem 33 estruturais/documentais,
6 com extensão de perfil, 9 externos/humanos e 9 adiados. Regras com
recorte nativo podem ainda exigir escopo, fontes e evidência em
rótulos sobrepostos. Não se elimina limitação jurídica por teste
sintético. A migração completa NATIVE-05 exige revisão competente
independente, evidência operacional e critérios de aceite material.
