import {test,after} from 'node:test';
import assert from 'node:assert/strict';
import {mkdtempSync,readFileSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,basename} from 'node:path';
import {spawnSync} from 'node:child_process';
import {stringify} from 'yaml';
import {loadSources,materialize,impactFor,verifyExport,verifyReceipt,sourcePin} from '../examples/regulatory-review-proposals/import-reviews.mjs';

const source=resolve('examples/regulatory-review-proposals/source');
const v=loadSources();
const dir=mkdtempSync(join(tmpdir(),'reg25-test-'));
after(()=>rmSync(dir,{recursive:true,force:true}));
const views=new Map();
function view(n){
  if(!views.has(n))views.set(n,materialize(n,join(dir,'rc'+n),v));
  return views.get(n);
}
function issue(n){return v.payload.records.find(r=>r.resolution===n);}
function question(n,id){return v.manifest.resolutions.find(r=>r.resolution===n).questions.find(q=>q.id===id);}
function answer(n,id){return issue(n).form.answers.find(a=>a.questionId===id);}

test('REG-25 verifies both archived forms, receipt and graph; 27 distinct questions',()=>{
  assert.deepEqual(v.payload.records.map(r=>r.form.answers.length),[16,11]);
  assert.equal(new Set(v.payload.records.flatMap(r=>r.form.answers.map(a=>a.questionId))).size,27);
  assert.ok(v.payload.records.every(r=>r.legalApproval==='not-granted'&&r.strictGate==='blocked'));
});
for(const file of [sourcePin.exportPath,sourcePin.graphPath,sourcePin.pinsPath]){
  test('REG-25 rejects mutation of '+basename(file),()=>{
    const b=[sourcePin.exportPath,sourcePin.graphPath,sourcePin.pinsPath].map(p=>readFileSync(join(source,basename(p))));
    const i=[sourcePin.exportPath,sourcePin.graphPath,sourcePin.pinsPath].indexOf(file);
    b[i]=Buffer.concat([b[i],Buffer.from(' ')]);
    assert.throws(()=>verifyExport(...b),/digest mismatch/);
  });
}
test('REG-25 rejects mutated receipt',()=>{
  const r=issue(16),b=readFileSync(join(source,'receipts',basename(r.source.receiptPath)));
  assert.throws(()=>verifyReceipt(r,Buffer.concat([b,Buffer.from(' ')])),/digest mismatch/);
});
for(const n of [16,17]){
  test('REG-25 RC'+n+' additive ReviewRecord pins all questions and preserves prior artifact digests',()=>{
    const {record,report,model}=view(n);
    assert.equal(report.questions,n===16?16:11);
    assert.equal(report.preservedArtifacts,n===16?744:280);
    assert.equal(report.reviewRecords,n===16?1:3);
    assert.equal(report.historicalDecisionCases,n===16?766:215);
    assert.equal(record.metadata.status,'draft');
    assert.equal(record.spec.recommendation,'requer-revisao');
    assert.equal(report.originalRecommendation,'encaminhar-para-revisao-independente');
    assert.equal(record.spec.targets.filter(t=>t.kind==='OpenQuestion').length,report.questions);
    assert.equal(model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization').length,n===16?32:8);
    assert.equal(model.artifacts.filter(a=>a.artifact.kind==='Evidence').length,0);
    assert.equal(model.diagnostics.filter(d=>d.code==='REVIEW_RECORD_PENDING').length,report.reviewRecords);
    for(const t of record.spec.targets)assert.equal(model.artifacts.find(a=>a.artifact.metadata.id===t.ref).digest,t.digest);
  });
}
test('REG-25 no duplicate A03/A04: pilot retained, other 11 captured',()=>{
  const {model,record}=view(17);
  assert.ok(record.spec.answers.every(a=>!['Q-RC17-A03','Q-RC17-A04'].includes(a.questionRef)));
  const old=model.artifacts.filter(a=>a.artifact.kind==='ReviewRecord'&&a.artifact.metadata.id!==record.metadata.id);
  assert.equal(old.length,2);
  assert.ok(old.every(x=>x.artifact.spec.targets.some(t=>t.ref==='Q-RC17-A03')&&x.artifact.spec.targets.some(t=>t.ref==='Q-RC17-A04')));
});
test('REG-25 stale question digest rejected independently of export hash',()=>{
  const id='Q-RC16-A01',q=question(16,id),a=structuredClone(answer(16,id));
  a.questionDigest='sha256:'+'0'.repeat(64);
  assert.throws(()=>impactFor(q,a,view(16).model),/Stale canonical OpenQuestion digest/);
});
test('REG-25 invented rule reference rejected; exact fragment impact explicitly distinguished',()=>{
  const id='Q-RC16-A01',q=question(16,id),a=structuredClone(answer(16,id));
  const impact=impactFor(q,a,view(16).model);
  assert.equal(impact.directRules.length,0);assert.equal(impact.fragmentRules.length,0);assert.ok(impact.requirements.length>0);
  a.affectedArtifacts=['BR-RC16-NOT-REAL'];assert.throws(()=>impactFor(q,a,view(16).model));
});
test('REG-25 RC17 A11 is proposal only; A08/A13 preserve separate source events',()=>{
  const {record,model}=view(17);
  const a=record.spec.answers.find(a=>a.id==='Q-RC17-A11');
  assert.equal(a.alternative,'A');assert.equal(a.disposition,'recomendar');assert.match(a.conditions.join(' '),/inconclusivo/);
  assert.ok(model.artifacts.find(a=>a.artifact.metadata.id==='Q-RC17-A11').artifact.spec.blocking);
  for(const id of ['Q-RC17-A08','Q-RC17-A13']){
    const a=record.spec.answers.find(a=>a.id===id);
    assert.ok(a.references.includes('2025/normativos_52767#art-9-par-5')&&a.references.includes('2025/normativos_52767#art-10-inc-II'));
  }
});
test('REG-25 overlay compiler rejects active, stale and out-of-scope ReviewRecords',()=>{
  const {record,service}=view(16);
  const files=service.workspace.productFiles().filter(f=>!f.path.endsWith(record.metadata.id+'.yaml'));
  for(const [mutate,code] of [
    [r=>r.metadata.status='active','REVIEW_RECORD_NOT_DRAFT'],
    [r=>r.spec.targets[0].digest='sha256:'+'0'.repeat(64),'REVIEW_STALE_TARGET'],
    [r=>r.spec.answers[0].questionRef='Q-ABSENT','REVIEW_ANSWER_SCOPE']
  ]){
    const r=structuredClone(record);mutate(r);
    const model=service.compile([...files,{path:'product/reviews/'+r.metadata.id+'.yaml',text:stringify(r)}]);
    assert.ok(model.diagnostics.some(d=>d.code===code&&d.severity==='error'));
  }
});
test('REG-25 materialized CLI validates non-strict, refuses strict and preserves existing output',()=>{
  view(16);
  const run=(...args)=>spawnSync(process.execPath,[resolve('dist/interfaces/cli/main.js'),'-C',join(dir,'rc16'),...args],{encoding:'utf8'});
  const ok=run('validate');assert.equal(ok.status,0,ok.stderr);
  const strict=run('validate','--strict');assert.equal(strict.status,1);
  assert.match(strict.stdout+strict.stderr,/REVIEW_RECORD_PENDING/);
  assert.throws(()=>materialize(16,join(dir,'rc16')),/must not exist/);
});
