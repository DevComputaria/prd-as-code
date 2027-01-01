import {test,after} from 'node:test';
import assert from 'node:assert/strict';
import {mkdtempSync,readFileSync,readdirSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {tmpdir} from 'node:os';
import {parse,stringify} from 'yaml';
import {services} from '../dist/bootstrap.js';
import {materialize as reg14} from '../examples/regulatory-coverage-complete/project.mjs';
import {check} from '../examples/regulatory-native-v3/project.mjs';

const fixtures=resolve('examples/regulatory-native-v3');
const dir=mkdtempSync(join(tmpdir(),'reg19-tests-'));after(()=>rmSync(dir,{recursive:true,force:true}));
const base=join(dir,'base');reg14(17,base);
const svc=services(base),native=svc.validate(false).model;
const folder=join(fixtures,'rc-17-2025','formalizations');
const artifacts=readdirSync(folder).map(f=>parse(readFileSync(join(folder,f),'utf8')));
const a8=artifacts.find(a=>a.spec.sourceIdentity.candidateId==='RC17-art-8-caput-base');
const a9=artifacts.find(a=>a.spec.sourceIdentity.candidateId==='RC17-art-9-par-2-inc-II-base');
function compile(extra){return svc.compile([...svc.workspace.productFiles(),...extra.map((a,i)=>({path:'product/formalizations/case-'+i+'.yaml',text:stringify(a,{aliasDuplicateObjects:false})}))]);}
function mutate(change,code,original=a8){
  const a=structuredClone(original);change(a);
  const model=compile([a]);
  assert.ok(model.diagnostics.some(d=>d.code===code&&d.severity==='error'),JSON.stringify(model.diagnostics.filter(d=>d.severity==='error')));
}
test('REG19 four actual candidates compile with historical digests, ReviewRecord, tests and strict blocks',()=>{
  const result=check();assert.deepEqual(result.resolutions.map(r=>[r.added,r.reviewRecords,r.modelCases,r.strictGate]),[[2,0,766,'blocked'],[2,2,215,'blocked']]);
  const m=compile(artifacts);assert.equal(m.diagnostics.filter(d=>d.severity==='error').length,0);
  assert.equal(m.diagnostics.filter(d=>d.code==='RFORM_PENDING'&&d.severity==='unsupported').length,2);
  assert.throws(()=>svc.assertValid(m,true));
  for(const old of native.artifacts)assert.equal(m.artifacts.find(a=>a.artifact.metadata.id===old.artifact.metadata.id).digest,old.digest);
  for(const a of artifacts){
    assert.ok(m.edges.some(e=>e.from===a.metadata.id&&e.to===a.spec.target.ref&&e.relation==='formalizes-candidate'));
    for(const q of a.spec.questionRefs)assert.ok(m.edges.some(e=>e.from===a.metadata.id&&e.to===q&&e.relation==='formalization-question'));
  }
});
const cases=[
 ['cannot activate',a=>a.metadata.status='active','SCHEMA_INVALID'],
 ['cannot review',a=>a.spec.review.status='reviewed','SCHEMA_INVALID'],
 ['cannot claim compliance',a=>a.spec.claim='compliant','SCHEMA_INVALID'],
 ['cannot pass strict',a=>a.spec.strictGate='passed','SCHEMA_INVALID'],
 ['target digest stale',a=>a.spec.target.digest='sha256:'+'0'.repeat(64),'RFORM_STALE_TARGET'],
 ['target nonexistent',a=>a.spec.target.ref='BR-ABSENT','UNRESOLVED_REFERENCE'],
 ['target wrong kind',a=>a.spec.target.ref=a.spec.questionRefs[0],'REFERENCE_TYPE'],
 ['source candidate mismatch',a=>a.spec.sourceIdentity.candidateId='different','RFORM_SOURCE_MISMATCH'],
 ['source locator mismatch',a=>a.spec.sourceIdentity.sourceLocator+='-altered','RFORM_SOURCE_MISMATCH'],
 ['source hash mismatch',a=>a.spec.sourceIdentity.sourceTextSha256='0'.repeat(64),'RFORM_SOURCE_MISMATCH'],
 ['branch wrong modality',a=>a.spec.branches[0].modality='permission','RFORM_MODALITY'],
 ['branch foreign source',a=>a.spec.branches[0].sourceFragmentRef='art-9-caput','RFORM_BRANCH_SOURCE'],
 ['duplicate branch',a=>a.spec.branches.push(structuredClone(a.spec.branches[0])),'RFORM_DUPLICATE_BRANCH'],
 ['duplicate binder',a=>a.spec.branches[0].bind.push(structuredClone(a.spec.branches[0].bind[0])),'RFORM_DUPLICATE_BINDER'],
 ['lost limitations',a=>a.spec.limitations=['not the original limitation'],'RFORM_LOST_LIMITATION'],
 ['lost questions',a=>a.spec.questionRefs=[],'RFORM_QUESTION_SCOPE'],
 ['foreign question',a=>a.spec.questionRefs=['Q-ABSENT'],'UNRESOLVED_REFERENCE'],
 ['unknown term',a=>a.spec.branches[0].bind[0].conceptRef='TERM-ABSENT','UNRESOLVED_REFERENCE'],
 ['lost predicate inventory',a=>a.spec.branches[0].unless=undefined,'RFORM_FACT_SCOPE'],
 ['undefined operator',a=>a.spec.branches[0].assertion={op:'elapsedDays'},'SCHEMA_INVALID'],
 ['free variable',a=>a.spec.branches[0].assertion.bindings=Object.fromEntries(Object.keys(a.spec.branches[0].assertion.bindings).map(x=>[x,'notbound'])),'RFORM_BINDING_TYPE'],
 ['absent fact',a=>a.spec.branches[0].assertion.factRef='FACT-ABSENT','UNRESOLVED_REFERENCE'],
 ['missing role',a=>a.spec.branches[0].assertion.bindings={},'RFORM_FACT_ROLES'],
];
for(const [label,edit,code] of cases)test('REG19 rejects '+label,()=>mutate(edit,code));
test('REG19 nested quantifier cannot escape its own typed scope',()=>{
  mutate(a=>{const branch=a.spec.branches[0];branch.assertion.variable=branch.bind[0].variable;},'RFORM_DUPLICATE_BINDER',a9);
});
test('REG19 duplicate source under a new ID and Evidence promotion are rejected',()=>{
  const copy=structuredClone(a8);copy.metadata.id+='-second';
  assert.ok(compile([a8,copy]).diagnostics.some(d=>d.code==='RFORM_DUPLICATE_SOURCE'));
  const m=compile([a8]),target=m.artifacts.find(x=>x.artifact.metadata.id===a8.metadata.id);
  const ev={apiVersion:a8.apiVersion,kind:'Evidence',metadata:{id:'EVD-PROBE',title:'invalid candidate evidence',status:'draft'},
    spec:{profile:'evidence/v1',subjectRef:a8.metadata.id,subjectDigest:target.digest,commit:'synthetic',producer:'test',executedAt:'2026-12-31T00:00:00Z',outcome:'passed'}};
  assert.ok(compile([a8,ev]).diagnostics.some(d=>d.code==='RFORM_NOT_EVIDENCE'&&d.severity==='error'));
});
