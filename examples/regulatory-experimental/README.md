# REG-16 — avaliador experimental de recortes SBVR em mundo aberto

[Issue #27](https://github.com/DevComputaria/prd-as-code/issues/27).
Referência técnica **sbvr-experimental/v1**, não perfil nativo de produção
nem conformidade com todo o padrão OMG SBVR. Artefatos YAML são modelos
de laboratório fora de product/; não mudam os 197 BusinessRule tipados,
os 159 parciais, os três sem fórmula, as 29 perguntas ou ReviewRecord.

## Semântica

- Fatos tipados usam `T`, `F` ou `U`; ausência de fato é U, não F.
  A lógica proposicional usa tabelas fortes de Kleene. Observações
  duplicadas/contraditórias e grupos de predicados mutuamente exclusivos
  com ambos T são rejeitados; não se infere a negação de um predicado pelo
  silêncio do outro.
- Quantificadores locais `forall` e `exists` possuem domínio tipado declarado.
  Domínio incompleto sem contraexemplo/testemunha decisivo resulta U;
  domínio completo vazio tem as verdades vacuosas da lógica clássica.
  Relatório marca ramos incompletos; nenhuma observação significa aprovação.
  Variáveis livres, papéis errados, domínio omitido ou binder duplicado falham.
- Cada ramo tem seus próprios binders, guarda e exceção. Guarda F: fora do
  recorte; U: escopo desconhecido; guarda T e exceção T: exceção documentada
  no recorte; exceção U: desconhecido. Só quando guarda T e exceção F se
  avalia a asserção factual. Modalidade está na metadata normativa, não é
  convertida em resultado de compliance; `applicable` significa apenas
  escopo do modelo experimental, não incidência jurídica integral.
- `elapsedDays` verifica diferença entre datas ISO de eventos distintos em
  política **sintética de dias corridos**. Data ausente/reversa dá U, data
  inválida/repetida é rejeitada. Não calcula prazo jurídico, calendário
  regulatório, suspensões, feriados ou exceções reais.

## Seis pilotos e 30 casos sintéticos

| RC | Dispositivo | Recorte |
|---|---|---|
| 16 | art. 4 §1 | binders locais separados para incisos I e II |
| 16 | art. 5 §2 | presença/ausência do conselho e diretoria, contraditórios rejeitados |
| 16 | art. 6 II | exceção cumulativa estritamente do ramo |
| 17 | art. 3 | ausência de autorização comprovada, não silêncio |
| 17 | art. 5 | escopo de apresentação e ausência comprovada; exceções pendentes |
| 17 | art. 10 II | quantificação existencial local, marcos distintos, 90/91 dias sintéticos |

Os resultados são observações factuais, não obrigação ou permissão
aprovada. RC17 art.3/5 não decidem as exceções ambíguas; art.10 II não
decide política legal de contagem. Não são regras executadas sobre um
serviço regulado, nem completude SBVR demonstrada.

## Uso

```sh
npm run experimental:check
node examples/regulatory-experimental/project.mjs --check ../LexFlow
npm test
```

`--generate ../LexFlow` exige a revisão fixada; deriva YAML por nome
canônico, casos, relatório e lock. Verifica assinaturas de cada predicado
contra FactType nativo e catálogo LexFlow; liga ao digest BR original,
source locator/hash, questões e limitações. A base REG-14/15 é verificada,
preservando 981 casos históricos; o avaliador executa 30 casos experimentais
separadamente e testes de verdade, domínio, exceção, tipos e data.
Gate estrito permanece bloqueado; fatos e eventos sintéticos não são Evidence.

### Execução de uma observação sintética

```sh
node examples/regulatory-experimental/project.mjs --evaluate rc-16-2025/models/<nome-do-modelo>.yaml /tmp/snapshot.json
```

O snapshot contém apenas `domains`, `facts` e `events` como nos casos
do YAML. A identidade do YAML é verificada no lock local antes da avaliação;
o resultado é uma observação factual sintética, não uma decisão regulatória.
