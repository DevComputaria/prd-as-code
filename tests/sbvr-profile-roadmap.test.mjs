import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {resolve} from 'node:path';
import {check,qualifyRows,validateContract} from '../examples/regulatory-profile-roadmap/project.mjs';
const read=p=>JSON.parse(readFileSync(resolve(p),'utf8'));
const root='examples/regulatory-profile-roadmap/';
const matrix=new Map(read('examples/regulatory-structural-review/rc-16-2025/residual-matrix.json').map(x=>[x.candidateId,x]));
const candidateRows=read('examples/regulatory-expansion/rc-16-2025/report.json').coverage.rows;
test('REG18 all 94 profile candidates have an auditable disposition, no native promotion',()=>{
  const report=check();
  assert.deepEqual(report.resolutions.map(r=>[r.totalEligible,r.newCandidateReviews,r.nativePartial,r.strictGate]),[[84,71,126,'blocked'],[10,0,33,'blocked']]);
  assert.deepEqual(report.resolutions.map(r=>[r.counts['experiment-existing-slice'],r.counts['deferred-existing-reason']]),[[9,4],[5,5]]);
  assert.deepEqual(report.resolutions.map(r=>[r.counts['technical-slice'],r.counts['profile-extension-required'],r.counts['external-or-human-blocked'],r.counts['structural-only-slice']]),[[23,6,9,33],[0,0,0,0]]);
  for(const n of [16,17]){
    const p=read(root+'rc-'+n+'-2025/report.json');
    assert.equal(p.nativeContractStatus,'proposed-not-implemented');
    assert.ok(p.records.every(x=>x.nativeStatus==='partial'&&x.strictGate==='blocked'&&x.reviewStatus==='pending'&&x.operationalEvidence==='not-collected'));
    assert.ok(p.records.every(x=>x.nativePredicateRefs.length>0&&x.nativePredicateRefs.every(f=>f.startsWith('FACT-RC'+n+'-'))));
    assert.ok(p.records.every(x=>x.recordName.startsWith('br-bcb-cmn-rc-2025-'+String(n).padStart(3,'0')+'--')));
    assert.equal(new Set(p.records.map(x=>x.recordName)).size,p.records.length);
  }
});
test('REG18 rejects missing, extra, duplicate, unsupported or empty candidate review and mismatched baseline',()=>{
  const a=read(root+'rc16-pending-review.json'),first=a[0];
  for(const m of [a.slice(1),[...a,first],[...a,{...first,candidateId:'RC16-nonexistent'}],
    [{...first,disposition:'approved'},...a.slice(1)],
    [{...first,rationale:''},...a.slice(1)]])
    assert.throws(()=>qualifyRows(candidateRows,matrix,m));
  assert.throws(()=>qualifyRows(candidateRows.map((r,i)=>i===0?{...r,questionRefs:['wrong']}:r),matrix,a));
});
test('REG18 proposed native contract rejects dependency errors and unverified promotion',()=>{
  const contract=read(root+'native-contract.json');validateContract(contract);
  assert.throws(()=>validateContract({...contract,status:'implemented'}));
  assert.throws(()=>validateContract({...contract,strictGate:'passed'}));
  assert.throws(()=>validateContract({...contract,candidateEnvelope:{...contract.candidateEnvelope,reviewStatus:'reviewed'}}));
  assert.throws(()=>validateContract({...contract,stages:contract.stages.slice().reverse()}));
  assert.throws(()=>validateContract({...contract,stages:contract.stages.map((x,i)=>i===0?{...x,acceptance:[]}:x)}));
});
