import {test,after} from 'node:test';import assert from 'node:assert/strict';
import {readFileSync,mkdtempSync,rmSync,writeFileSync} from 'node:fs';
import {join,resolve} from 'node:path';import {tmpdir} from 'node:os';import {spawnSync} from 'node:child_process';
import {check,taskSelection,validateSelection,materialize} from '../examples/regulatory-native-technical/project.mjs';
import {observeCandidate} from '../dist/domain/sbvr-native-observation.js';
const root=resolve('examples/regulatory-native-technical'),load=p=>JSON.parse(readFileSync(p,'utf8'));
test('REG24 all 23 REG18 technical candidates implemented; 109 new cases and 88 previous, strict blocked',()=>{
  const r=check();
  assert.deepEqual(r.resolutions.map(x=>[x.preservedArtifacts,x.reviewRecords,x.historicalDecisionCases,x.priorRform,x.addedRform,x.totalRform,x.reviewedTechnical,x.priorNativeCases,x.newNativeCases,x.totalNativeCases,x.observations,x.expectedRejections,x.strictGate]),[
    [721,0,766,9,23,32,23,45,109,154,330,1,'blocked'],
    [280,2,215,8,0,8,0,43,0,43,51,0,'blocked']
  ]);assert.deepEqual(r.resolutions[0].blockedTechnical,[]);
  const report=load(join(root,'rc-16-2025/report.json'));
  assert.deepEqual(r.resolutions.map(x=>[x.residualCoverage.totalPartial,x.residualCoverage.withNativeSlice,x.residualCoverage.withoutNativeSlice,x.residualCoverage.profileTotal,x.residualCoverage.profileWithNativeSlice,x.residualCoverage.profileWithoutNativeSlice]),[[126,32,94,84,32,52],[33,8,25,10,5,5]]);
  for(const n of [16,17]){
    const crosswalk=load(join(root,'rc-'+n+'-2025/residual-coverage.json'));
    assert.equal(crosswalk.rows.length,crosswalk.totalPartial);
    assert.equal(crosswalk.rows.filter(x=>x.nativeRecorte!==null).length,crosswalk.withNativeSlice);
    assert.ok(crosswalk.rows.every(x=>x.nativeStatus==='partial'&&x.strictGate==='blocked'&&x.reviewStatus==='pending'&&x.operationalEvidence==='not-collected'));
  }
  for(const c of report.candidates){
    assert.ok(c.technicalReview.improvement&&c.reg18Action&&c.reg18AcceptanceTest);
    assert.deepEqual([...new Set(c.cases.flatMap(x=>x.observed.observations.map(o=>o.assertion)))].sort(),['F','T','U']);
    assert.ok(c.cases.every(x=>x.observed.snapshotDigest.startsWith('sha256:')&&x.input.datasetKind==='synthetic'));
  }
});
test('REG24 exact technical selection rejects omission, duplication, extra unrelated model or incomplete blocker',()=>{
  const groups=[load(join(root,'rc16-a.json')),load(join(root,'rc16-b.json'))],task=taskSelection(),a=groups[0];
  assert.equal(validateSelection(groups,task).models.length,23);
  assert.throws(()=>validateSelection([{...a,models:a.models.slice(1)},groups[1]],task));
  assert.throws(()=>validateSelection([{...a,models:[...a.models,a.models[0]]},groups[1]],task));
  assert.throws(()=>validateSelection([{...a,models:[...a.models,{...a.models[0],candidateId:'RC16-UNKNOWN'}]},groups[1]],task));
  assert.throws(()=>validateSelection([{...a,models:a.models.slice(1),review:a.review.slice(1),blocked:[{candidateId:a.models[0].candidateId,reason:''}]},groups[1]],task));
});
const dir=mkdtempSync(join(tmpdir(),'reg24-tests-'));after(()=>rmSync(dir,{recursive:true,force:true}));
test('REG24 actual CLI observes independent technical facts, not a global compliance verdict',()=>{
  const base=join(dir,'rc16'),{service,model}=materialize(16,base),report=load(join(root,'rc-16-2025/report.json'));
  const c=report.candidates.find(x=>x.candidateId==='RC16-art-10-caput-base'),sample=c.cases.find(x=>x.id==='fraude-distinta-negativa-pld-sem-fato');
  const res=observeCandidate(model,c.formalization.ref,sample.input);
  assert.deepEqual(res.observations.map(o=>[o.branchId,o.assertion]),[['kyc','T'],['fraude','F'],['pld-ft','U']]);
  assert.equal(res.strictGate,'blocked');assert.equal(res.operationalEvidence,'not-collected');assert.ok(!Object.hasOwn(res,'compliant'));
  assert.equal(model.artifacts.filter(x=>x.artifact.kind==='RuleFormalization').length,32);
  const path=join(dir,'snapshot.json');writeFileSync(path,JSON.stringify(sample.input));
  const cli=resolve('dist/interfaces/cli/main.js'),cmd=(...args)=>spawnSync(process.execPath,[cli,'-C',base,'--json',...args],{encoding:'utf8'});
  const r=cmd('observe',c.formalization.ref,'--snapshot',path);assert.equal(r.status,0,r.stderr);
  assert.deepEqual(JSON.parse(r.stdout).observations,res.observations);assert.equal(cmd('validate','--strict').status,1);assert.equal(service.load().baseline,model.baseline);
});
