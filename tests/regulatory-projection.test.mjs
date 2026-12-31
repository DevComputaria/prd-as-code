import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { resolve } from 'node:path';
import { services } from '../dist/bootstrap.js';
import { verifyProjection } from '../examples/regulatory-v2/gates.mjs';

const hash=b=>createHash('sha256').update(b).digest('hex');
const root=n=>resolve('examples/regulatory-v2/rc-'+n+'-2025');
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
