import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import {services} from '../dist/bootstrap.js';
import {hash} from '../examples/regulatory-v2/gates.mjs';
import {partition,check,materialize,checkMutations} from '../examples/regulatory-coverage-complete/project.mjs';
const work=resolve('examples/regulatory-coverage-complete'),old=resolve('examples/regulatory-coverage');
const read=p=>JSON.parse(readFileSync(p,'utf8'));
test('REG14 every remaining requirement accounted for, no duplicate or silent exclusion',()=>{
  for(const n of [16,17]){
    const r=read(join(old,'rc-'+n+'-2025','coverage-report.json')),s=read(join(work,'rc'+n+'-cases.json')),b=read(join(work,'rc'+n+'-blocked.json'));
    assert.equal(partition(n,s,b,r).length,n===16?71:24);
    assert.throws(()=>partition(n,s.slice(1),b,r));
    assert.throws(()=>partition(n,[...s,s[0]],b,r));
  }
});
test('REG14 cumulative models execute, report distinguishes model and operational status',()=>{
  const r=check();
  for(const x of r.resolutions){
    assert.equal(x.directRequirements+x.withoutDirectScenario,x.requirements);
    assert.equal(x.modelCases,x.priorModelCases+x.newCases);
    assert.equal(x.decisionMutations,x.newDirectRequirements*4);
    assert.equal(x.structuralChecks,x.requirements);assert.equal(x.structuralMutations,x.requirements);
    assert.equal(x.strict,'blocked');assert.equal(x.operationalEvidence,'not-collected');
  }
  assert.equal(r.resolutions[1].reviewRecords,2);
});
test('REG14 all previous identities byte-identical and every new name semantic',()=>{
  for(const n of [16,17]){
    const previousPath=join(old,'rc-'+n+'-2025','name-index.json'),before=read(previousPath),after=read(join(work,'rc-'+n+'-2025','name-index.json'));
    assert.equal(after.baseNameIndexSha256,hash(readFileSync(previousPath)));
    assert.equal(after.total,before.entries.length+after.entries.length);assert.equal(after.deltaCount,after.entries.length);
    assert.equal(new Set([...before.entries,...after.entries].map(r=>r.canonicalName)).size,after.total);
    assert.ok(after.entries.filter(r=>r.namespace==='prd-reg14').every(r=>r.originalId.endsWith(r.canonicalName)));
    const report=read(join(work,'rc-'+n+'-2025','coverage-report.json'));
    assert.ok(report.requirementsDetail.every(x=>x.fullAcceptanceVerified===false&&x.operationalEvidence==='not-collected'));
  }
});
test('REG14 actual cumulative RC17 CLI: no proof of compliance, review targets unchanged',()=>{
  const tmp=mkdtempSync(join(tmpdir(),'reg14-cli-'));
  try{
    const p=join(tmp,'rc17'),r=materialize(17,p);assert.equal(r.reviewRecords,2);
    const model=services(p).load();const d=model.artifacts.find(x=>x.artifact.kind==='Decision'&&x.artifact.metadata.id.startsWith('DEC-br-')&&x.artifact.spec.output.values.includes('RECORTE_DOCUMENTADO'));
    assert.equal(checkMutations(d.artifact.spec).length,4);
    const cli=resolve('dist/interfaces/cli/main.js'),run=(...args)=>spawnSync(process.execPath,[cli,'-C',p,...args],{encoding:'utf8'});
    assert.equal(run('validate').status,0);assert.equal(run('validate','--strict').status,1);
    assert.equal(run('test','--require-tests','--require-bound-scenarios').status,0);
  }finally{rmSync(tmp,{recursive:true,force:true});}
});
