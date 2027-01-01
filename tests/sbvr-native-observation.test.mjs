import {test,after} from 'node:test';import assert from 'node:assert/strict';
import {readFileSync,mkdtempSync,rmSync,writeFileSync} from 'node:fs';
import {join,resolve} from 'node:path';import {tmpdir} from 'node:os';import {spawnSync} from 'node:child_process';
import {describeObservation,observeCandidate} from '../dist/domain/sbvr-native-observation.js';
import {check,materialize} from '../examples/regulatory-native-observation/project.mjs';
const root=resolve('examples/regulatory-native-observation'),dir=mkdtempSync(join(tmpdir(),'reg21-tests-'));after(()=>rmSync(dir,{recursive:true,force:true}));
const base=join(dir,'base'),{service,model}=materialize(17,base);
const report=JSON.parse(readFileSync(join(root,'rc-17-2025','report.json'),'utf8'));
const composition=report.candidates.find(c=>c.candidateId==='RC17-art-10-caput-base'),id=composition.formalization.ref;
const first=composition.cases[0].input;
const failure=(fn,code)=>assert.throws(fn,e=>e.code===code);
test('REG21 actual native factual adapter reexecutes 25 prior cases and 8 corrected cases; no artifact changes',()=>{
  const r=check();
  assert.deepEqual(r.resolutions.map(x=>[x.formalizations,x.priorCasesReexecuted,x.newCorrectedCases,x.observations,x.preservedArtifacts,x.reviewRecords,x.historicalDecisionCases,x.strictGate]),[[3,15,0,42,715,0,766,'blocked'],[3,10,8,26,275,2,215,'blocked']]);
  const result=observeCandidate(model,id,first);
  assert.deepEqual(result.observations,composition.cases[0].expected.observations);
  assert.equal(result.claim,'synthetic-factual-observation-only');assert.equal(result.operationalEvidence,'not-collected');assert.equal(result.strictGate,'blocked');
  assert.match(result.snapshotDigest,/^sha256:[a-f0-9]{64}$/);
  assert.equal(result.snapshotDigest,observeCandidate(model,id,JSON.parse(JSON.stringify(first))).snapshotDigest);
  assert.notEqual(result.snapshotDigest,observeCandidate(model,id,composition.cases[1].input).snapshotDigest);
  assert.equal(Object.hasOwn(result,'passed'),false);assert.equal(Object.hasOwn(result,'compliant'),false);
  assert.equal(result.observations.find(x=>x.branchId==='B-COMUNICA').scope,'outside-slice');
  assert.equal(Object.keys(describeObservation(model,id).predicates).length,3);
});
test('REG21 unknown vs negative, incomplete/witness and corrected guard are all distinct in native API',()=>{
  const observations=composition.cases.map(c=>observeCandidate(model,id,c.input));
  const b=observations.map(r=>r.observations.find(o=>o.branchId==='B-COMUNICA'));
  assert.deepEqual(b.map(x=>[x.scope,x.assertion]),[['outside-slice','U'],['unknown','U'],['applicable','T'],['applicable','F'],['applicable','U'],['outside-slice','U'],['applicable','U'],['applicable','T']]);
  assert.ok(observations[7].incompleteBranches.includes('B-COMUNICA'));
});
test('REG21 rejects malformed, stale, unknown or contradictory inputs; no temporal events or real evidence accepted',()=>{
  const changes=[
    [x=>x.formalization.digest='sha256:'+'0'.repeat(64),'STALE_OBSERVATION_TARGET'],
    [x=>x.formalization.ref='RFORM-OTHER','STALE_OBSERVATION_TARGET'],
    [x=>x.datasetKind='operational','INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.claim='compliant','INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.expected='passed','INVALID_OBSERVATION_SNAPSHOT'],
    [x=>delete x.snapshot.domains[Object.keys(x.snapshot.domains)[0]],'INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.domains['TERM-UNKNOWN']={members:[],complete:true},'INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.domains[Object.keys(x.snapshot.domains)[0]].complete='maybe','INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.facts.push({...x.snapshot.facts[0],value:'F'}),'INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.facts[0].fact='FACT-UNKNOWN','INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.facts[0].value='X','INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.facts[0].bindings={unknown:'X'},'INVALID_OBSERVATION_SNAPSHOT'],
    [x=>x.snapshot.events=[{event:'EVENT-UNKNOWN',date:'2026-01-01',bindings:{}}],'INVALID_OBSERVATION_SNAPSHOT'],
  ];
  for(const [edit,code] of changes){const x=structuredClone(first);edit(x);failure(()=>observeCandidate(model,id,x),code);}
  failure(()=>observeCandidate(model,'RFORM-UNKNOWN',first),'UNKNOWN_FORMALIZATION');
  failure(()=>observeCandidate({...model,diagnostics:[...model.diagnostics,{severity:'error',code:'INVALID',message:'test'}]},id,first),'INVALID_OBSERVATION_MODEL');
});
test('REG21 CLI observe describes exact IDs, returns factual output and refuses stale input; strict still fails',()=>{
  const cli=resolve('dist/interfaces/cli/main.js'),run=(...args)=>spawnSync(process.execPath,[cli,'-C',base,'--json',...args],{encoding:'utf8'});
  const describe=run('observe',id,'--describe');assert.equal(describe.status,0,describe.stderr);
  const description=JSON.parse(describe.stdout);assert.deepEqual(description.formalization,first.formalization);
  assert.ok(description.types.every(x=>x.startsWith('TERM-RC17-')));assert.ok(Object.keys(description.predicates).every(x=>x.startsWith('FACT-RC17-')));
  const path=join(dir,'snapshot.json');writeFileSync(path,JSON.stringify(first));
  const observed=run('observe',id,'--snapshot',path);assert.equal(observed.status,0,observed.stderr);
  assert.deepEqual(JSON.parse(observed.stdout).observations,composition.cases[0].expected.observations);
  const stale=structuredClone(first);stale.formalization.digest='sha256:'+'0'.repeat(64);writeFileSync(path,JSON.stringify(stale));
  const refused=run('observe',id,'--snapshot',path);assert.equal(refused.status,2);assert.match(refused.stderr,/STALE_OBSERVATION_TARGET/);
  writeFileSync(path,JSON.stringify(first).replace('"datasetKind":"synthetic"','"datasetKind":"operational","datasetKind":"synthetic"'));
  const duplicate=run('observe',id,'--snapshot',path);assert.equal(duplicate.status,2);assert.match(duplicate.stderr,/INVALID_OBSERVATION_SNAPSHOT/);
  const invalid=run('observe',id,'--describe','--snapshot',path);assert.equal(invalid.status,2);
  assert.equal(run('validate','--strict').status,1);assert.equal(run('test','--require-tests').status,0);
  assert.equal(service.load().baseline,model.baseline,'Observation must not mutate product');
});
