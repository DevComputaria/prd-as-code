import {test} from 'node:test';
import assert from 'node:assert/strict';
import {mkdtempSync,readFileSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import {stringify} from 'yaml';
import {services} from '../dist/bootstrap.js';
import {check,readAndVerify,materialize,verifyExport,sourcePin} from '../examples/regulatory-review/import-reviews.mjs';

const loaded=readAndVerify();
const records=loaded.records;
const base=services(loaded.base.p);
const reviewFiles=records.map(a=>({path:'product/reviews/'+a.metadata.id+'.yaml',text:stringify(a,{aliasDuplicateObjects:false})}));
function modelWith(artifacts){
  return base.compile([...base.workspace.productFiles(),...artifacts.map(a=>({path:'product/reviews/'+a.metadata.id+'.yaml',text:stringify(a,{aliasDuplicateObjects:false})}))]);
}
function mutate(f,code){
  const copies=structuredClone(records);f(copies);const model=modelWith(copies);
  assert.ok(model.diagnostics.some(d=>d.code===code&&d.severity==='error'),JSON.stringify(model.diagnostics.filter(d=>d.severity==='error')));
}
test('REG-10 two native ReviewRecord artifacts compile, pin eight targets each, and are not Evidence',()=>{
  const model=base.compile([...base.workspace.productFiles(),...reviewFiles]);
  assert.ok(model.diagnostics.every(d=>d.severity!=='error'));
  assert.equal(model.artifacts.filter(a=>a.artifact.kind==='ReviewRecord').length,2);
  assert.equal(model.diagnostics.filter(d=>d.code==='REVIEW_RECORD_PENDING').length,2);
  for(const r of records){
    const refs=model.edges.filter(e=>e.from===r.metadata.id&&e.relation.startsWith('reviews-'));
    assert.equal(refs.length,8);assert.equal(refs.filter(e=>e.relation==='reviews-question').length,2);
    assert.equal(refs.filter(e=>e.relation==='reviews-rule').length,3);
    assert.equal(refs.filter(e=>e.relation==='reviews-requirement').length,3);
  }
  assert.equal(model.artifacts.filter(a=>a.artifact.kind==='Evidence').length,0);
  assert.equal(records[1].spec.answers.filter(a=>a.disposition==='inconclusivo').length,2);
});
const mutations=[
 ['active promotion',a=>a[0].metadata.status='active','REVIEW_RECORD_NOT_DRAFT'],
 ['legal approval',a=>a[1].spec.legalApproval='granted','SCHEMA_INVALID'],
 ['verified competence',a=>a[0].spec.competence='verified','SCHEMA_INVALID'],
 ['operational evidence',a=>a[0].spec.operationalEvidence='passed','SCHEMA_INVALID'],
 ['strict pass',a=>a[1].spec.strictGate='passed','SCHEMA_INVALID'],
 ['invalid date',a=>a[0].spec.source.createdAt='2026-02-30T18:33:30Z','REVIEW_TIMESTAMP'],
 ['chronological order',a=>a[0].spec.source.updatedAt='2026-01-01T00:00:00Z','REVIEW_TIMESTAMP'],
 ['wrong comment link',a=>a[0].spec.source.commentUrl+='-fake','REVIEW_COMMENT_IDENTITY'],
 ['reference body mismatch',a=>a[0].spec.source.bodySha256='0'.repeat(64),'REVIEW_RECORD_IDENTITY'],
 ['duplicate comment version',a=>{a[1].spec.source=structuredClone(a[0].spec.source);},'REVIEW_DUPLICATE_SOURCE'],
 ['stale artifact',a=>a[0].spec.targets[0].digest='sha256:'+'0'.repeat(64),'REVIEW_STALE_TARGET'],
 ['orphan',a=>a[0].spec.targets[0].ref='Q-ABSENT','UNRESOLVED_REFERENCE'],
 ['wrong reference kind',a=>a[0].spec.targets[0].kind='BusinessRule','REFERENCE_TYPE'],
 ['missing requirement coverage',a=>a[0].spec.targets=a[0].spec.targets.filter(t=>t.kind!=='Requirement'),'REVIEW_TARGET_COVERAGE'],
 ['duplicate target',a=>a[0].spec.targets.push(a[0].spec.targets[0]),'REVIEW_DUPLICATE_TARGET'],
 ['duplicate answer',a=>a[0].spec.answers.push(a[0].spec.answers[0]),'REVIEW_DUPLICATE_ANSWER'],
 ['unanswered question',a=>a[0].spec.answers.pop(),'REVIEW_ANSWER_SCOPE'],
 ['foreign question',a=>a[0].spec.answers[0].questionRef='Q-NOT-SCOPED','REVIEW_ANSWER_SCOPE'],
 ['technical legal conclusion',a=>a[0].spec.answers[0].disposition='admitido','REVIEW_WRONG_DISPOSITION'],
 ['draft approval recommendation',a=>a[1].spec.recommendation='aprovar-recomendacao','REVIEW_LEGAL_PROMOTION'],
 ['path escape',a=>a[0].spec.source.exportPath='../foo','REVIEW_SOURCE_IDENTITY'],
];
for(const [name,change,code] of mutations)test('REG-10 reject '+name,()=>mutate(change,code));
test('REG-10 pinned export tampering rejected and historical product still verifies',()=>{
  const path=resolve('examples/regulatory-review/rc17-art6/source/lexflow-reviews.json');
  const bytes=readFileSync(path);
  assert.equal(verifyExport(bytes).projectionSha256,sourcePin.projectionSha256);
  const edited=JSON.parse(bytes);edited.records[1].legalApproval='granted';
  assert.throws(()=>verifyExport(Buffer.from(JSON.stringify(edited))));
  assert.equal(check().strict,'blocked');
});
test('REG-10 actual CLI validates additive overlay, strict fails, historical cases execute',()=>{
  const dir=mkdtempSync(join(tmpdir(),'review-overlay-test-'));
  try {
    const out=join(dir,'product'),report=materialize(out,loaded.records,loaded.base);
    assert.equal(report.reviewRecords,2);assert.equal(report.artifacts,220);assert.equal(report.modelCases,10);
    const cli=resolve('dist/interfaces/cli/main.js');
    const run=(...args)=>spawnSync(process.execPath,[cli,'-C',out,...args],{encoding:'utf8'});
    const valid=run('validate');assert.equal(valid.status,0,valid.stderr);assert.match(valid.stdout+valid.stderr,/REVIEW_RECORD_PENDING/);
    assert.equal(run('validate','--strict').status,1);
    assert.equal(run('test','--require-tests','--require-bound-scenarios').status,0);
    assert.throws(()=>materialize(out,loaded.records,loaded.base));
  }finally{rmSync(dir,{recursive:true,force:true});}
});
