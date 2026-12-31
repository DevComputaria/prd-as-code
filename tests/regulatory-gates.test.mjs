import { test } from 'node:test';
import assert from 'node:assert/strict';
import { cpSync, mkdtempSync, readFileSync, writeFileSync, rmSync, unlinkSync } from 'node:fs';
import { join,resolve } from 'node:path';
import { tmpdir } from 'node:os';
import { spawnSync } from 'node:child_process';
import { services } from '../dist/bootstrap.js';
import { hash,root,readLock,verifyFiles,verifyLockAnchor,verifyProjection,verifyCases,inspectModule } from '../examples/regulatory-v2/gates.mjs';
import { verifyEvidence } from '../examples/regulatory-v2/evidence.mjs';

const snapshots=new Map([16,17].map(n=>[n,{lock:readLock(n),model:services(root(n)).load()}]));
const mutate=(n,f)=>{const {lock,model}=structuredClone(snapshots.get(n));f(lock,model);assert.throws(()=>verifyProjection(n,lock,model));};
const art=(m,id)=>m.artifacts.find(a=>a.artifact.metadata.id===id).artifact;
for(const n of [16,17]){
  test('REG-07 RC'+n+' report distinguishes inventory, model and operational evidence',()=>{
    const r=inspectModule(n);assert.equal(r.gates.strictReview,'blocked');
    assert.equal(r.operationalEvidence.count,0);assert.equal(r.decisionModel.typedRulesExecuted,0);
    assert.equal(r.decisionModel.directRequirementCoverage.tested,n===16?6:3);
    assert.equal(r.decisionModel.directRequirementCoverage.notTested,n===16?91:41);
    assert.equal(r.decisionModel.total,n===16?20:10);
    assert.equal(r.reviewQueue.length,n===16?16:13);
    assert.equal(r.inventory.temporalRecords,n===16?10:22);
  });
  const mutations={
    'removed question':(l,m)=>{m.artifacts=m.artifacts.filter(x=>x.artifact.metadata.id!==l.ambiguities[0].prdId);},
    'fake legal approval':(l,m)=>{art(m,l.ambiguities[0].prdId).spec.blocking=false;},
    'tampered category':(l,m)=>{const r=art(m,l.requirements[0].id);r.spec.category=r.spec.category==='quality'?'functional':'quality';},
    'wrong requirement origin':(l,m)=>{art(m,l.requirements[0].id).spec.externalRefs.find(x=>x.system==='bacen-navigator').identifier+='-fake';},
    'orphan context relation':(l)=>{l.contextRelations[0].to[0]='absent';},
    'missing condition':(l,m)=>{const c=l.candidates.find(c=>c.condition.text);art(m,c.id).spec.applicability.conditionText=null;},
    'missing exception':(l,m)=>{const c=l.candidates.find(c=>c.condition.exceptionRefs.length);art(m,c.id).spec.applicability.exceptionRefs=[];},
    'missing temporal evidence':(l,m)=>{const c=l.candidates.find(c=>c.temporal.length);art(m,c.id).spec.temporal=[];},
    'missing formula':(l,m)=>{const c=l.candidates.find(c=>c.formalizationStatus!=='review-required');delete art(m,c.id).spec.formulation;},
    'stale source commit':(l,m)=>{art(m,l.candidates[0].id).spec.sourceIdentity.revision='a'.repeat(40);},
    'dangling artifact link':(l,m)=>{art(m,l.requirements[0].id).links.push({relation:'related-to',target:'BR-ABSENT'});},
    'fake evidence':(l,m)=>{m.artifacts.push({artifact:{kind:'Evidence',metadata:{id:'EVD-FAKE',status:'draft'},spec:{}}});}
  };
  for(const [key,fn] of Object.entries(mutations))test('REG-07 RC'+n+' mutation: '+key,()=>mutate(n,fn));
  test('REG-07 RC'+n+' scenario binding and decision result mutations',()=>{
    const model=services(root(n)).load(),run=services(root(n)).testModel(model);
    const bad=structuredClone(run);bad.tests[0].scenario=bad.tests[1].scenario;assert.throws(()=>verifyCases(n,model,bad));
    const wrong=structuredClone(run);wrong.tests[0].actual='APPROVED';assert.throws(()=>verifyCases(n,model,wrong));
    const missing=structuredClone(model);missing.scenarios[0].tags=missing.scenarios[0].tags.filter(x=>!x.startsWith('@requirement_'));assert.throws(()=>verifyCases(n,missing,run));
  });
  test('REG-07 RC'+n+' stale or jointly rewritten lock rejected; missing/extra/mutated file fails',()=>{
    const l=readLock(n),bytes=readFileSync(join(root(n),'projection-lock.json'));
    verifyLockAnchor(n,bytes);assert.throws(()=>verifyLockAnchor(n,Buffer.from(JSON.stringify({...l,status:'active'}))));
    const tmp=mkdtempSync(join(tmpdir(),'reg07-mutation-'));
    try{cpSync(root(n),tmp,{recursive:true});verifyFiles(n,l,tmp);
      const name=Object.keys(l.artifactHashes)[0],p=join(tmp,'product',name),original=readFileSync(p);
      writeFileSync(p,Buffer.concat([original,Buffer.from('\n# changed')]));
      assert.throws(()=>verifyFiles(n,l,tmp));const rewritten=structuredClone(l);rewritten.artifactHashes[name]=hash(readFileSync(p));
      assert.throws(()=>verifyLockAnchor(n,Buffer.from(JSON.stringify(rewritten))));
      writeFileSync(p,original);unlinkSync(p);assert.throws(()=>verifyFiles(n,l,tmp));
      writeFileSync(p,original);writeFileSync(join(tmp,'product','extra.yaml'),'unexpected: true');assert.throws(()=>verifyFiles(n,l,tmp));
    }finally{rmSync(tmp,{recursive:true,force:true});}
  });
}
test('REG-07 CLI outputs JSON with a passing model gate and deliberately blocked compliance',()=>{
  const cli=resolve('examples/regulatory-v2/check.mjs'),run=(...args)=>spawnSync(process.execPath,[cli,...args],{encoding:'utf8',maxBuffer:5*1024*1024});
  const happy=run();assert.equal(happy.status,0,happy.stderr);let report=JSON.parse(happy.stdout);
  assert.equal(report.modelGate,'passed');assert.equal(report.strictCompliance,'blocked');assert.equal(report.externalSources,'not-checked');
  assert.equal(report.modules.flatMap(m=>m.decisionModel.cases).length,30);
  const strict=run('--require-compliance');assert.equal(strict.status,2);assert.equal(JSON.parse(strict.stdout).strictCompliance,'blocked');
  const missing=run('--lexflow','/missing');assert.equal(missing.status,1);assert.equal(JSON.parse(missing.stdout).externalSources,'failed');
});
test('REG-07 evidence package integrity only, mutation rejection (synthetic test fixture)',()=>{
  const model=snapshots.get(16).model,subject=model.artifacts.find(x=>x.artifact.kind==='Requirement');
  const dir=mkdtempSync(join(tmpdir(),'reg07-synthetic-evidence-'));
  const fields={resolution:16,subjectRef:subject.artifact.metadata.id,subjectDigest:subject.digest,sourceCommit:'a'.repeat(40),producer:'synthetic-unit-test-fixture',runId:'fixture-1',testId:'TEST-FIXTURE',executedAt:'2026-01-01T00:00:00.000Z',outcome:'inconclusive'};
  const result={schemaVersion:'regulatory-test-result/v1',...fields,observation:'Synthetic test fixture; not an actual operational result'};
  const models=new Map([[16,model]]);
  const write=(r,change={})=>{const bytes=JSON.stringify({...result,...change});writeFileSync(join(dir,'result.json'),bytes);writeFileSync(join(dir,'evidence.json'),JSON.stringify({schemaVersion:'regulatory-evidence-submission/v1',records:[{...fields,resultFile:'result.json',resultSha256:hash(bytes),...r}]}));};
  try{
    write({});const [r]=verifyEvidence(dir,models);assert.equal(r.outcome,'inconclusive');assert.equal(r.producerAuthenticity,'not-verified');assert.equal(r.legalReview,'not-assessed');
    write({subjectDigest:'sha256:'+'0'.repeat(64)});assert.throws(()=>verifyEvidence(dir,models));
    write({outcome:'passed'});assert.throws(()=>verifyEvidence(dir,models));
    write({resultFile:'../result.json'});assert.throws(()=>verifyEvidence(dir,models));
    write({});writeFileSync(join(dir,'result.json'),'tampered');assert.throws(()=>verifyEvidence(dir,models));
  }finally{rmSync(dir,{recursive:true,force:true});}
});
