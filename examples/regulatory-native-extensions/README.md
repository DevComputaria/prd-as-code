# REG-22 / NATIVE-04 — exclusividade explícita e tempo sintético

[Issue #39](https://github.com/DevComputaria/prd-as-code/issues/39).
Dois novos RFORM nativos originados dos pilotos REG16: RC16 art. 5º §2
e RC17 art. 10 II. Os seis RFORM anteriores não foram modificados.

- **RC16:** `exclusiveGroups` relaciona os dois FactTypes de existência
  e inexistência do conselho, com assinatura idêntica, fragmento e
  justificativa. T/T para a mesma instituição no mesmo snapshot é
  contraditório. Não infere completude, F a partir de U, nem exclusividade
  entre atos de aprovação. Ausência de evidência não escolhe a diretoria.
- **RC17:** `eventTypes` declara eventos sintéticos com ID e FactType,
  assinatura derivada dos papéis nativos; `temporalTests` copia registro
  documental P90D do dispositivo original (data nula), marca a política
  `synthetic-calendar-days-v1` e separa efetivação de comunicação.
  O operador `elapsedDays` usa a restrição declarada e vincula os mesmos
  papéis de correlação. 90 dias T, 91 F, data ausente ou intervalo reverso
  U; datas inválidas e eventos duplicados rejeitados.
- A temporalidade é apenas aritmética sobre datas ISO sintéticas, não
  vencimento jurídico. Não se calculam calendários, feriados, dias úteis,
  suspensões, anos ou meses; a presença de evento não prova o fato
  associado. A exclusividade é declaração explícita de interpretação
  factual candidata, não inferência automática nem validação jurídica.

Dez casos REG16 reexecutados pela via nativa (nove avaliados, uma
rejeição contraditória esperada), 13 observações. Com os 33 anteriores,
43 casos nativos (35 históricos experimentais reexecutados, 8 novos
corrigidos), 81 observações e uma rejeição prevista. Os 990 digests
anteriores, os dois ReviewRecord, 981 decisões e 85 casos históricos
experimentais permanecem intactos. Total de oito RFORM candidatas.
Os outros pilotos ainda não estão todos nativos.

## Executar

```sh
npm run native:extensions:check
node examples/regulatory-native-extensions/project.mjs --check ../LexFlow
node examples/regulatory-native-extensions/project.mjs --materialize 17 /tmp/rc17-native-04
node dist/interfaces/cli/main.js -C /tmp/rc17-native-04 observe <RFORM-ID> --describe
node dist/interfaces/cli/main.js -C /tmp/rc17-native-04 observe <RFORM-ID> --snapshot <snapshot.json>
```

Use o ID e digest do snapshot correspondente sob
`rc-17-2025/snapshots/` ou `rc-16-2025/snapshots/`. O relatório contém
todos os casos e resultados; o lock fixa fonte e artefatos. A descrição
inclui eventos, restrições e exclusões apenas quando declarados.
`--generate ../LexFlow` exige origem Git fixada.

O compilador confere o registro temporal contra o alvo v2, a fonte,
papéis, referências e correlação. O domínio valida valor factual e
data observada em separado. O gate strict permanece bloqueado, as 159
fórmulas parciais, três sem fórmula e 29 questões não são encerradas.
Não há Evidence, parecer ou conformidade integral. NATIVE-05 requer
revisão formal e evidências reais de uma instituição.
