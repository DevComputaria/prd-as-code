import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdtempSync,cpSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import {parse,stringify} from 'yaml';
import {services} from '../dist/bootstrap.js';
import {materialize as reg11} from '../examples/regulatory-formalization/project.mjs';
import {verifyInputs,verifyNative,project,check,materialize} from '../examples/regulatory-refinement/project.mjs';
const work=resolve('examples/regulatory-refinement'),reg11Work=resolve('examples/regulatory-formalization');
const source=name=>readFileSync(join(work,'source',name));
const input=n=>[source('revision-lock.json'),source('rc'+n+'-delta.yaml'),source('rc'+n+'-review.json')];
test('REG12 complete audit and 15 native changes, both resolutions, RC17 review composition',()=>{
  const r=check();assert.deepEqual(r.resolutions.map(x=>[x.reviewed,x.changes,x.typedFormulas,x.questions,x.modelCases,x.strict]),[[126,12,162,16,20,'blocked'],[33,3,35,13,10,'blocked']]);
  assert.equal(r.resolutions[1].combinedReviewRecords,2);assert.equal(r.resolutions[1].combinedStrict,'blocked');
});
for(const n of [16,17]){
  test('REG12 RC'+n+' rejects tampering with revision, audit, delta',()=>{
    for(let i=0;i<3;i++){const a=input(n);a[i]=Buffer.concat([a[i],Buffer.from('\n')]);assert.throws(()=>verifyInputs(n,...a),/Digest mismatch/);}
  });
  test('REG12 RC'+n+' rejects stale or missing native delta, false promotion',()=>{
    const tmp=mkdtempSync(join(tmpdir(),'reg12-mutation-')),p=join(tmp,'base'),dir=join(tmp,'delta');
    try{
      reg11(n,p);
      const lock=JSON.parse(readFileSync(join(reg11Work,'rc-'+n+'-2025','overlay-lock.json'),'utf8'));
      const changes=project(n,verifyInputs(n,...input(n)),services(p).load(),lock);
      cpSync(join(work,'rc-'+n+'-2025','delta'),dir,{recursive:true});verifyNative(n,changes,dir);
      const c=changes.find(a=>a.artifact.kind==='BusinessRule'),file=join(dir,c.path.slice(8)),original=readFileSync(file,'utf8');
      const mutation=parse(original);mutation.spec.review.status='approved';mutation.metadata.status='active';writeFileSync(file,stringify(mutation));
      assert.throws(()=>verifyNative(n,changes,dir),/Stale native delta/);
      writeFileSync(file,original);rmSync(file);assert.throws(()=>verifyNative(n,changes,dir));
    }finally{rmSync(tmp,{recursive:true,force:true});}
  });
}
test('REG12 CLI existing ReviewRecord targets remain identical; strict fails, cases pass',()=>{
  const tmp=mkdtempSync(join(tmpdir(),'reg12-cli-'));
  try{
    const path=join(tmp,'rc17'),r=materialize(17,path,true);assert.equal(r.reviewRecords,2);
    const m=services(path).load();
    for(const a of m.artifacts.filter(x=>x.artifact.kind==='ReviewRecord'))for(const t of a.artifact.spec.targets)assert.equal(m.artifacts.find(x=>x.artifact.metadata.id===t.ref).digest,t.digest);
    const cli=resolve('dist/interfaces/cli/main.js'),run=(...args)=>spawnSync(process.execPath,[cli,'-C',path,...args],{encoding:'utf8'});
    assert.equal(run('validate').status,0);assert.equal(run('validate','--strict').status,1);
    assert.equal(run('test','--require-tests','--require-bound-scenarios').status,0);
    assert.throws(()=>materialize(17,path,true),/must not exist/);
    assert.throws(()=>materialize(16,join(tmp,'rc16'),true),/RC17-only/);
  }finally{rmSync(tmp,{recursive:true,force:true});}
});
