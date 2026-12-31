import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,cpSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import {parse,stringify} from 'yaml';
import {services} from '../dist/bootstrap.js';
import {verifyInputs,verifyNative,project,check,materialize} from '../examples/regulatory-formalization/project.mjs';
import {root,readLock} from '../examples/regulatory-v2/gates.mjs';

const work=resolve('examples/regulatory-formalization');
const source=name=>readFileSync(join(work,'source',name));
const inputs=n=>[source('revision-lock.json'),source('rc'+n+'-delta.yaml'),source('rc'+n+'-audit.json')];
test('REG11 deterministically verifies both additive projections and RC17 review compatibility',()=>{
  const r=check();
  assert.equal(r.externalSources,'offline-pinned-delta-audit-only');
  assert.deepEqual(r.resolutions.map(x=>[x.changes,x.typedRules,x.typedFormulas,x.questions,x.modelCases,x.strict]),[[48,165,162,16,20,'blocked'],[11,35,35,13,10,'blocked']]);
  assert.equal(r.resolutions[1].combinedReviewRecords,2);
  assert.equal(r.resolutions[1].combinedStrict,'blocked');
});
for(const n of [16,17]){
  test('REG11 RC'+n+' rejects modified lock, delta and audit bytes',()=>{
    for(const i of [0,1,2]){
      const b=inputs(n);b[i]=Buffer.concat([b[i],Buffer.from('\n')]);
      assert.throws(()=>verifyInputs(n,...b),/Digest mismatch/);
    }
  });
  test('REG11 RC'+n+' rejects stale, missing, extra and promoted delta YAML',()=>{
    const base={lock:readLock(n),model:services(root(n)).load()};
    const changes=project(n,verifyInputs(n,...inputs(n)),base);
    const temp=mkdtempSync(join(tmpdir(),'reg11-mut-')),dir=join(temp,'delta');
    try{
      cpSync(join(work,'rc-'+n+'-2025','delta'),dir,{recursive:true});
      verifyNative(n,changes,dir);
      const rule=changes.find(c=>c.artifact.kind==='BusinessRule'),file=join(dir,rule.path.slice(8));
      const original=readFileSync(file,'utf8'),a=parse(original);
      a.spec.review.status='approved';a.metadata.status='active';writeFileSync(file,stringify(a));
      assert.throws(()=>verifyNative(n,changes,dir),/Stale native delta/);
      writeFileSync(file,original);
      const extra=join(dir,'unexpected.yaml');writeFileSync(extra,original);
      assert.throws(()=>verifyNative(n,changes,dir));rmSync(extra);
      rmSync(file);assert.throws(()=>verifyNative(n,changes,dir));
    }finally{rmSync(temp,{recursive:true,force:true});}
  });
}
test('REG11 CLI materialization preserves historical review targets and fails strict',()=>{
  const tmp=mkdtempSync(join(tmpdir(),'reg11-cli-'));
  try{
    const path=join(tmp,'rc17'),r=materialize(17,path,true);
    assert.equal(r.reviewRecords,2);assert.equal(r.strict,'blocked');assert.equal(r.modelCases,10);
    const svc=services(path),m=svc.load();
    for(const a of m.artifacts.filter(a=>a.artifact.kind==='ReviewRecord'))for(const t of a.artifact.spec.targets)assert.equal(m.artifacts.find(a=>a.artifact.metadata.id===t.ref).digest,t.digest);
    const cli=resolve('dist/interfaces/cli/main.js'),run=(...a)=>spawnSync(process.execPath,[cli,'-C',path,...a],{encoding:'utf8'});
    assert.equal(run('validate').status,0);assert.equal(run('validate','--strict').status,1);
    assert.equal(run('test','--require-tests','--require-bound-scenarios').status,0);
    assert.throws(()=>materialize(17,path,true),/must not exist/);
    assert.throws(()=>materialize(16,join(tmp,'rc16'),true),/RC17-only/);
  }finally{rmSync(tmp,{recursive:true,force:true});}
});
