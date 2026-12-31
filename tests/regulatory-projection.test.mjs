import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { resolve } from 'node:path';
import { services } from '../dist/bootstrap.js';
import { pins } from '../examples/regulatory-v2/project.mjs';

const hash=b=>createHash('sha256').update(b).digest('hex');
const root=n=>resolve('examples/regulatory-v2/rc-'+n+'-2025');
export function verifyProjection(n,lock,model){
  assert.equal(lock.status,'draft');assert.equal(lock.schemaVersion,'regulatory-projection/v2');
  assert.equal(lock.sourceLock.lexflow.commit,pins.lexflow);assert.equal(lock.sourceLock.navigator.commit,pins.navigator);
  const byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a.artifact]));
  assert.equal(byId.size,model.artifacts.length);
  assert.ok([...byId.values()].every(a=>a.metadata.status==='draft'&&a.kind!=='Evidence'));
  const fragments=new Map(lock.fragments.map(f=>[f.id,f]));
  assert.equal(fragments.size,n===16?173:47);
  for(const f of fragments.values()){
    assert.equal(hash(f.sourceText),f.sourceTextSha256);
    assert.equal(f.sourceLocator,lock.sourceLock.navigator.documentKey+'#'+f.id);
    for(const ref of [...f.children,...f.ancestorScopeRefs,...(f.parent?[f.parent]:[])])assert.ok(fragments.has(ref));
  }
  const typed=[...byId.values()].filter(a=>a.kind==='BusinessRule'&&a.spec.profile==='sbvr-typed/v2');
  assert.equal(typed.length,n===16?165:35);
  assert.deepEqual(typed.map(a=>a.metadata.id).sort(),lock.candidates.map(c=>c.id).sort());
  for(const c of lock.candidates){
    const a=byId.get(c.id), f=fragments.get(c.sourceFragment);
    assert.ok(f);assert.ok(f.candidateRuleIds.includes(c.candidateId));
    assert.equal(a.spec.sourceIdentity.identifier,c.candidateId);
    assert.equal(a.spec.sourceIdentity.revision,pins.lexflow);
    assert.equal(a.spec.sourceIdentity.navigatorRevision,pins.navigator);
    assert.equal(a.spec.sourceIdentity.sourceLocator,f.sourceLocator);
    assert.equal(a.spec.sourceIdentity.sourceTextSha256,f.sourceTextSha256);
    assert.equal(a.spec.sourceIdentity.snapshotSha256,lock.sourceLock.navigator.snapshotSha256);
    assert.equal(a.spec.review.status,'pending');
    assert.deepEqual(a.spec.applicability,{conditionText:c.condition.text,conditionRefs:c.condition.refs,exceptionRefs:c.condition.exceptionRefs});
    assert.deepEqual(a.spec.temporal,c.temporal);
    for(const id of [...c.contextRefs,...c.condition.refs,...c.condition.exceptionRefs])assert.ok(fragments.has(id),id);
  }
  const questions=[...byId.values()].filter(a=>a.kind==='OpenQuestion');
  assert.equal(questions.length,n===16?16:13);
  assert.deepEqual(questions.map(a=>a.metadata.id).sort(),lock.ambiguities.map(a=>a.prdId).sort());
  for(const q of lock.ambiguities){assert.equal(byId.get(q.prdId).spec.blocking,true);assert.equal(q.reviewStatus,'pending');}
  for(const c of lock.candidates)assert.deepEqual(byId.get(c.id).spec.review.questionRefs,c.ambiguityRefs.map(id=>lock.ambiguities.find(q=>q.id===id).prdId));
  for(const [kind,ids] of [['Term',lock.vocabulary.terms],['FactType',lock.vocabulary.facts]])assert.deepEqual([...byId.values()].filter(a=>a.kind===kind&&a.spec.profile==='sbvr-typed/v2').map(a=>a.metadata.id).sort(),ids.slice().sort());
  const requirements=[...byId.values()].filter(a=>a.kind==='Requirement');
  assert.equal(requirements.length,n===16?97:44);
  assert.deepEqual(requirements.map(x=>x.metadata.id).sort(),lock.requirements.map(x=>x.id).sort());
  for(const r of lock.requirements){
    const a=byId.get(r.id);
    assert.equal(a.spec.category,r.category);assert.ok(r.rationale&&r.domains.length);
    assert.equal(a.spec.attributes.domains,r.domains.join(';'));
    assert.ok(r.sourceFragments.length);for(const id of r.sourceFragments)assert.ok(fragments.has(id));
    for(const id of r.candidateIds){const c=lock.candidates.find(x=>x.candidateId===id);assert.ok(c&&r.sourceFragments.includes(c.sourceFragment));assert.ok(a.links.some(l=>l.relation==='governed-by'&&l.target===c.id));}
    for(const id of r.ambiguityRefs)assert.ok(a.links.some(l=>l.target===lock.ambiguities.find(q=>q.id===id).prdId));
  }
  assert.deepEqual([...new Set(requirements.map(x=>x.spec.category))].sort(),['constraint','functional','quality']);
}
for(const n of [16,17]){
  test('REG-06 RC'+n+' source pins, coverage, categories, draft and historical cases',()=>{
    const p=root(n), lock=JSON.parse(readFileSync(resolve(p,'projection-lock.json'))),s=services(p);
    const model=s.load();assert.equal(s.validate(false).valid,true);assert.equal(s.validate(true).valid,false);
    verifyProjection(n,lock,model);
    for(const [file,sha] of Object.entries(lock.artifactHashes))assert.equal(hash(readFileSync(resolve(p,'product',file))),sha,file);
    assert.deepEqual(model.artifacts.filter(a=>a.artifact.kind==='Requirement'&&!a.artifact.metadata.id.endsWith('-QUALITY')&&!a.artifact.metadata.id.endsWith('-CONSTRAINT')).map(a=>a.artifact.metadata.id).sort(),services(resolve('examples/regulatory/rc-'+n+'-2025')).load().artifacts.filter(a=>a.artifact.kind==='Requirement').map(a=>a.artifact.metadata.id).sort());
  });
  test('REG-06 RC'+n+' missing typed candidate, stale fragment, false activation rejected',()=>{
    const p=root(n), lock=JSON.parse(readFileSync(resolve(p,'projection-lock.json'))),m=services(p).load();
    const missing=structuredClone(m);missing.artifacts=missing.artifacts.filter(a=>a.artifact.metadata.id!==lock.candidates[0].id);
    assert.throws(()=>verifyProjection(n,lock,missing));
    const stale=structuredClone(lock);stale.fragments[0].sourceText+=' adulterado';assert.throws(()=>verifyProjection(n,stale,m));
    const active=structuredClone(m);active.artifacts[0].artifact.metadata.status='active';assert.throws(()=>verifyProjection(n,lock,active));
  });
}
