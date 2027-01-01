import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {tmpdir} from 'node:os';
import {spawnSync} from 'node:child_process';
import {services} from '../dist/bootstrap.js';
import {root,readLock} from '../examples/regulatory-v2/gates.mjs';
import {readContract,canonical,scope,check,materialize,requirementContract} from '../examples/regulatory-coverage/project.mjs';
const work=resolve('examples/regulatory-coverage');
test('REG13 exact contract uses same canonical names across languages and acts',()=>{
  const {g,indexes}=readContract();
  assert.equal(indexes.get(16).entries.length,1056);assert.equal(indexes.get(17).entries.length,401);
  const a=indexes.get(16).act,args=[['art-5-par-2'],'regra','Aprovação de políticas','prd','BR-123',g];
  assert.equal(scope(args[0]),'art-005-par-002');
  assert.ok(canonical(a,...args).includes('--aprovacao-de-politicas--'));
  assert.notEqual(canonical(a,...args),canonical({...a,actYear:2026},...args));
  assert.notEqual(canonical(a,...args),canonical({...a,type:'Instrução Normativa'},...args));
  assert.throws(()=>canonical(a,[],'unknown','foo','prd','id',g));
  assert.throws(()=>canonical(a,['unknown-source'],'regra','foo','prd','id',g));
});
test('REG13 both cumulative projections and 222 decision model cases, not compliance',()=>{
  const r=check();
  assert.deepEqual(r.resolutions.map(x=>[x.requirements,x.structuralChecks,x.negativeMutations,x.directRequirements,x.withoutDirectScenario,x.modelCases,x.nameCount,x.strict]),[[97,97,97,26,71,127,1022,'blocked'],[44,44,44,20,24,95,533,'blocked']]);
  assert.equal(r.resolutions[1].reviewRecords,2);
});
test('REG13 native naming registry covers every artifact and semantic IDs for new decisions',()=>{
  for(const n of [16,17]){
    const dir=join(work,'rc-'+n+'-2025');
    const index=JSON.parse(readFileSync(join(dir,'name-index.json'),'utf8')),lock=JSON.parse(readFileSync(join(dir,'coverage-lock.json'),'utf8'));
    assert.equal(index.total,index.entries.length);
    assert.equal(new Set(index.entries.map(x=>x.canonicalName)).size,index.total);
    const added=index.entries.filter(x=>x.namespace==='prd-reg13');
    assert.ok(added.every(x=>x.originalId.endsWith(x.canonicalName)));
    assert.ok(added.every(x=>x.canonicalName.startsWith('br-bcb-cmn-rc-2025-'+String(n).padStart(3,'0')+'--')));
    assert.equal(Object.keys(lock.delta).length,n===16?40:34);
    const reqs=index.entries.filter(x=>x.kind==='requisito');assert.equal(reqs.length,n===16?97:44);
    assert.ok(reqs.every(r=>r.fragmentRefs.length&&r.lexflowAliases.length));
  }
});
test('REG13 requirement contract rejects source, acceptance and binding mutation',()=>{
  const n=16,lock=readLock(n),m=services(root(n)).load(),by=new Map(m.artifacts.map(a=>[a.artifact.metadata.id,a])),fr=new Map(lock.fragments.map(f=>[f.id,f])),r=lock.requirements.find(r=>r.candidateIds.length&&r.ambiguityRefs.length);
  const a=by.get(r.id).artifact;
  assert.equal(requirementContract(a,r,by,fr).status,'verified-specification-contract');
  for(const mutate of [x=>x.spec.acceptance=[],x=>x.spec.externalRefs=x.spec.externalRefs.filter(r=>r.system!=='bacen-navigator'),x=>x.links=x.links.filter(l=>l.relation!=='governed-by')]){
    const x=structuredClone(a);mutate(x);assert.throws(()=>requirementContract(x,r,by,fr));
  }
});
test('REG13 actual CLI runs cumulative RC17 model, keeps strict blocked and review targets intact',()=>{
  const tmp=mkdtempSync(join(tmpdir(),'reg13-cli-'));
  try{
    const p=join(tmp,'rc17'),r=materialize(17,p);assert.equal(r.modelCases,95);assert.equal(r.reviewRecords,2);
    const cli=resolve('dist/interfaces/cli/main.js'),run=(...args)=>spawnSync(process.execPath,[cli,'-C',p,...args],{encoding:'utf8'});
    assert.equal(run('validate').status,0);assert.equal(run('validate','--strict').status,1);
    assert.equal(run('test','--require-tests','--require-bound-scenarios').status,0);
    assert.throws(()=>materialize(17,p),/must not exist/);
  }finally{rmSync(tmp,{recursive:true,force:true});}
});
