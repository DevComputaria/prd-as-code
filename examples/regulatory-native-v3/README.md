# REG-19 — NATIVE-01 / RuleFormalization

[Issue #33](https://github.com/DevComputaria/prd-as-code/issues/33).
Primeira etapa do perfil nativo planejado na REG18. O PRD adiciona um
kind nativo `RuleFormalization` draft, sem substituir BusinessRule
existente. O schema, compilador e grafo de referências são funcionais.
Não há execução factual nativa nem aprovação.

| Resolução | Dispositivos |
|---|---|
| RC16 | Art. 6 III e IV: duas modalidades e exceções cumulativas locais |
| RC17 | Art. 8 caput (A11) e art. 9 §2 II (A13): preservação de questões e testemunhas locais |

São quatro arquivos YAML com nomes canônicos, originados de modelos
experimentais REG17 exatos, vinculados a BusinessRule por ID/digest,
revisão do próprio alvo, fragmento, hash do texto e identidade semântica.
A seleção evita operadores temporais e exclusividade não suportados
na NATIVE-01. Os 20 casos sintéticos anteriores são referências de
proveniência do experimento, **não** testes executados da regra nativa.

## Uso

```sh
npm run native:formalization:check
node examples/regulatory-native-v3/project.mjs --check ../LexFlow
node examples/regulatory-native-v3/project.mjs --materialize 16 /tmp/rc16-native-01
node dist/interfaces/cli/main.js -C /tmp/rc16-native-01 validate
node dist/interfaces/cli/main.js -C /tmp/rc16-native-01 validate --strict
```

`--generate ../LexFlow` exige origem Git fixada. A materialização é
aditiva e exige diretório ainda inexistente. Testes verificam todos os
digests históricos (712 RC16/272 RC17) e os dois ReviewRecord RC17,
mantendo 981 casos históricos intactos. O strict falha intencionalmente
com `RFORM_PENDING`; schema e compilador rejeitam promoção, alteração de
digest, vínculos ausentes, fonte/modo incompatível, escopo lexical
quebrado, mudanças em limites/perguntas e evidência de candidato.

Consulte [o perfil](../../framework/profiles/sbvr-typed-v3.md).
NATIVE-02–05 permanecem pendentes; 159 fórmulas parciais e 29 questões
não foram encerradas. Nenhuma interpretação jurídica está aprovada.
