import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { spawnSync } from 'node:child_process';
import { services } from '../dist/bootstrap.js';
import { inspectModule, verifyModule, verifyStructuralCoverage } from '../examples/regulatory/verify-model.mjs';

const cli = resolve('dist/interfaces/cli/main.js');
const root = n => resolve(`examples/regulatory/rc-${n}-2025`);
const catalog = n => JSON.parse(readFileSync(resolve(root(n),'regulatory-catalog.json'),'utf8'));
const run = (n,...args) => spawnSync(process.execPath,[cli,'-C',root(n),...args],{encoding:'utf8'});
for (const [n, count] of [[16,81],[17,36]]) {
  test(`RC ${n}: every pinned LexFlow rule has a draft PRD mapping`, () => {
    const result=inspectModule(n);
    assert.equal(result.mappedRules,count);
    assert.equal(result.structuredFragments,n===16?173:47);
    assert.equal(result.decisionCasesPassed,result.decisionCases);
    assert.equal(run(n,'validate').status,0);
    const cliTest=run(n,'test','--require-tests','--require-bound-scenarios');
    assert.equal(cliTest.status,0,cliTest.stderr+cliTest.stdout);
  });
  test(`RC ${n}: incomplete mapping, missing ambiguity and false activation are rejected`, () => {
    const c=catalog(n),s=services(root(n)),model=s.load();
    const missing=structuredClone(c); missing.rules.pop();
    assert.throws(()=>verifyModule(n,missing,model));
    const dup=structuredClone(c); dup.rules[0]=dup.rules[1];
    assert.throws(()=>verifyModule(n,dup,model));
    const ambiguityRemoved=structuredClone(c);
    const row=ambiguityRemoved.rules.find(r=>r.ambiguityIds.length>0);
    row.prdIds=row.prdIds.filter(id=>id!==`Q-RC${n}-${row.ambiguityIds[0].replace('-', '')}`);
    assert.throws(()=>verifyModule(n,ambiguityRemoved,model));
    const active=structuredClone(model);active.artifacts[0].artifact.metadata.status='active';
    assert.throws(()=>verifyModule(n,c,active));
    const noSource=structuredClone(model);
    const req=noSource.artifacts.find(a=>a.artifact.kind==='Requirement');
    req.artifact.spec.externalRefs=[];
    assert.throws(()=>verifyModule(n,c,noSource));
    const coverage=JSON.parse(readFileSync(resolve(root(n),'structural-coverage.json'),'utf8'));
    const missingFragment=structuredClone(coverage);missingFragment.fragments.pop();
    assert.throws(()=>verifyStructuralCoverage(n,missingFragment,c,model));
    const wrongFragment=structuredClone(model);
    const linkedReq=wrongFragment.artifacts.find(a=>a.artifact.kind==='Requirement').artifact;
    const external=linkedReq.spec.externalRefs.find(e=>e.system==='bacen-navigator');
    const original=external.identifier;
    external.identifier=original.split('#')[0]+'#art-999-caput';
    assert.throws(()=>verifyStructuralCoverage(n,coverage,c,wrongFragment));
    const lexId=linkedReq.spec.externalRefs.find(e=>e.system==='lexflow').identifier;
    const wrongExisting=coverage.fragments.find(f=>!f.ruleIds?.includes(lexId)&&!f.prdIds?.includes(linkedReq.metadata.id));
    external.identifier=original.split('#')[0]+'#'+wrongExisting.fragment;
    assert.throws(()=>verifyStructuralCoverage(n,coverage,c,wrongFragment));


  });
  test(`RC ${n}: pending interpretations block strict approval`, () => {
    const s=services(root(n)),v=s.validate(true);
    assert.equal(v.valid,false);
    assert.ok(v.model.diagnostics.some(d=>d.code==='NARRATIVE_RULE'));
    assert.ok(v.model.diagnostics.some(d=>d.code==='OPEN_QUESTION'));
    assert.equal(run(n,'validate','--strict').status,1);
  });
}
