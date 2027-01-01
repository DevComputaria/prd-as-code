import {test,after} from 'node:test';import assert from 'node:assert/strict';
import {mkdtempSync,readFileSync,rmSync,writeFileSync,readdirSync} from 'node:fs';
import {join,resolve} from 'node:path';import {tmpdir} from 'node:os';import {spawnSync} from 'node:child_process';
import {parse,stringify} from 'yaml';
import {check,materialize} from '../examples/regulatory-native-extensions/project.mjs';
import {observeCandidate,describeObservation} from '../dist/domain/sbvr-native-observation.js';

const root=resolve('examples/regulatory-native-extensions'),dir=mkdtempSync(join(tmpdir(),'reg22-tests-'));after(()=>rmSync(dir,{recursive:true,force:true}));
const {service,model}=materialize(17,join(dir,'rc17')),rc16=materialize(16,join(dir,'rc16'));
const report=n=>JSON.parse(readFileSync(join(root,'rc-'+n+'-2025','report.json'),'utf8'));
const r16=report(16),r17=report(17),id16=r16.formalization.ref,id17=r17.formalization.ref;
const first=r17.cases[0].input;
const candidate=(n)=>{const folder=join(root,'rc-'+n+'-2025','formalizations');return parse(readFileSync(join(folder,readdirSync(folder)[0]),'utf8'));};
const a16=candidate(16),a17=candidate(17);
function err(fn,code){assert.throws(fn,e=>e.code===code);}
test('REG22 10 original temporal/exclusion cases reexecuted natively, one expected rejection; history preserved',()=>{
  const r=check();assert.deepEqual(r.resolutions.map(x=>[x.priorArtifacts,x.added,x.priorCasesReexecuted,x.observations,x.expectedRejections,x.reviewRecords,x.historicalDecisionCases,x.strictGate]),[[715,1,5,8,1,0,766,'blocked'],[275,1,5,5,0,2,215,'blocked']]);
  assert.deepEqual(r17.cases.map(c=>c.observed.observations[0].assertion),['T','F','U','U','U']);
  assert.equal(r16.cases[4].expectedRejection,'mutually exclusive facts both observed true');
});
test('REG22 exclusivity is explicit, T/T rejected, U does not activate the alternative',()=>{
  const a=observeCandidate(rc16.model,id16,r16.cases[3].input);assert.ok(a.observations.every(x=>x.assertion==='U'&&x.scope==='unknown'));
  err(()=>observeCandidate(rc16.model,id16,r16.cases[4].input),'INVALID_OBSERVATION_SNAPSHOT');
  const explicit=describeObservation(rc16.model,id16);assert.equal(explicit.exclusiveGroups.length,1);assert.equal(explicit.exclusiveGroups[0].facts.length,2);
});
test('REG22 synthetic events: exact roles, P90D reference; invalid, duplicate and foreign observations rejected',()=>{
  const d=describeObservation(model,id17);assert.equal(d.temporalTests[0].documentary.amount,'P90D');assert.equal(d.temporalTests[0].policy,'synthetic-calendar-days-v1');
  assert.equal(Object.keys(d.eventTypes).length,2);
  const mutations=[
    x=>x.snapshot.events[0].date='2026-02-30',
    x=>x.snapshot.events.push(structuredClone(x.snapshot.events[0])),
    x=>x.snapshot.events[0].event='EVENT-RC17-UNKNOWN',
    x=>x.snapshot.events[0].bindings={wrong:'x'}
  ];
  for(const fn of mutations){const x=structuredClone(first);fn(x);err(()=>observeCandidate(model,id17,x),'INVALID_OBSERVATION_SNAPSHOT');}
  const r=observeCandidate(model,id17,first);assert.equal(r.observations[0].assertion,'T');assert.equal(r.strictGate,'blocked');assert.equal(r.operationalEvidence,'not-collected');
});
function compileMutation(n,edit,code){
  const source=n===16?a16:a17,svc=n===16?rc16.service:service;
  const x=structuredClone(source);edit(x);
  const files=svc.workspace.productFiles().filter(f=>!f.text.includes('id: '+source.metadata.id+'\n'));
  const m=svc.compile([...files,{path:'product/formalizations/mutated.yaml',text:stringify(x,{aliasDuplicateObjects:false})}]);
  assert.ok(m.diagnostics.some(d=>d.code===code&&d.severity==='error'),JSON.stringify(m.diagnostics.filter(d=>d.severity==='error')));
}
const temporalMutations=[
 ['legal policy',x=>x.spec.temporalTests[0].policy='legal-calendar','SCHEMA_INVALID'],
 ['wrong bound',x=>x.spec.temporalTests[0].maxDays=91,'RFORM_TEMPORAL_SOURCE'],
 ['altered documentary',x=>x.spec.temporalTests[0].documentary.note='invented','RFORM_TEMPORAL_SOURCE'],
 ['synthetic documentary date',x=>x.spec.temporalTests[0].documentary.date='2026-12-01','RFORM_TEMPORAL_SOURCE'],
 ['unknown event fact',x=>x.spec.eventTypes[0].factRef='FACT-UNKNOWN','RFORM_EVENT_SOURCE'],
 ['wrong event source',x=>x.spec.eventTypes[0].sourceFragmentRef='art-9-caput','RFORM_EVENT_SOURCE'],
 ['duplicate events',x=>x.spec.eventTypes.push(x.spec.eventTypes[0]),'RFORM_EVENT_DUPLICATE'],
 ['same start end',x=>x.spec.temporalTests[0].endEventRef=x.spec.temporalTests[0].startEventRef,'RFORM_TEMPORAL_EVENT'],
 ['undeclared interval',x=>x.spec.branches[0].assertion.body.operands[1].constraintRef='UNKNOWN','RFORM_TEMPORAL_EVENT'],
 ['incorrect event roles',x=>x.spec.branches[0].assertion.body.operands[1].start.bindings={wrong:'i'},'RFORM_EVENT_ROLES'],
 ['temporal guard',x=>x.spec.branches[0].when=x.spec.branches[0].assertion.body.operands[1],'RFORM_TEMPORAL_SCOPE'],
 ['unused declared interval',x=>x.spec.branches[0].assertion.body=x.spec.branches[0].assertion.body.operands[0],'RFORM_TEMPORAL_UNUSED'],
];
for(const [label,edit,code] of temporalMutations)test('REG22 rejects '+label,()=>compileMutation(17,edit,code));
test('REG22 rejects duplicate, foreign and inconsistent exclusivity groups',()=>{
  compileMutation(16,x=>x.spec.exclusiveGroups.push(x.spec.exclusiveGroups[0]),'RFORM_DUPLICATE_EXCLUSIVITY');
  compileMutation(16,x=>x.spec.exclusiveGroups[0].facts[0]='FACT-UNKNOWN','RFORM_EXCLUSIVITY_FACT');
  compileMutation(16,x=>x.spec.exclusiveGroups[0].sourceFragmentRef='art-10-caput','RFORM_EXCLUSIVITY_SOURCE');
  compileMutation(17,x=>x.spec.exclusiveGroups=[{facts:['FACT-RC17-F-EFETIVA-NOME','FACT-RC17-F-COMUNICA-NOME'],sourceFragmentRef:'art-10-inc-II',rationale:'synthetic invalid role test'}],'RFORM_EXCLUSIVITY_SIGNATURE');
});
test('REG22 CLI observe evaluates synthetic events but remains strict blocked',()=>{
  const file=join(dir,'snapshot.json');writeFileSync(file,JSON.stringify(first));
  const cli=resolve('dist/interfaces/cli/main.js'),run=(...args)=>spawnSync(process.execPath,[cli,'-C',join(dir,'rc17'),'--json',...args],{encoding:'utf8'});
  const r=run('observe',id17,'--snapshot',file);assert.equal(r.status,0,r.stderr);assert.deepEqual(JSON.parse(r.stdout).observations,r17.cases[0].expected.observations);
  assert.equal(run('validate','--strict').status,1);
});
