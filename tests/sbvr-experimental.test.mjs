import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,readdirSync,writeFileSync,mkdtempSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve} from 'node:path';
import {parse} from 'yaml';
import {evaluateOpenWorld,validateModel,not,all,any,implies,quantified} from '../dist/domain/sbvr-experimental.js';
import {check,evaluateRegistered} from '../examples/regulatory-experimental/project.mjs';

const fact=(variable='x')=>({op:'fact',fact:'F',bindings:{role:variable}});
function model(assertion=fact()){
  return {types:['C'],predicates:{F:{role:'C'},G:{role:'C'}},eventTypes:{START:{role:'C'},END:{role:'C'}},
    branches:[{id:'branch',bind:[{variable:'x',concept:'C'}],assertion}]};
}
const snap=(facts=[],events=[],complete=true,members=['e'])=>({domains:{C:{members,complete}},facts,events});
const f=(fact,value,entity='e')=>({fact,bindings:{role:entity},value});
const observation=(m,s)=>evaluateOpenWorld(m,s).observations[0];
test('REG16 Strong Kleene complete binary truth tables',()=>{
  const V=['T','U','F'],A=[['T','U','F'],['U','U','F'],['F','F','F']],O=[['T','T','T'],['T','U','U'],['T','U','F']];
  assert.deepEqual(V.map(not),['F','U','T']);
  for(let i=0;i<3;i++)for(let j=0;j<3;j++){
    assert.equal(all([V[i],V[j]]),A[i][j]);assert.equal(any([V[i],V[j]]),O[i][j]);assert.equal(implies(V[i],V[j]),O[2-i][j]);
  }
});
test('REG16 absence is unknown, explicit false remains different',()=>{
  assert.equal(observation(model(),snap()).assertion,'U');
  assert.equal(observation(model(),snap([f('F','F')])).assertion,'F');
  assert.equal(observation(model({op:'not',operand:fact()}),snap()).assertion,'U');
  assert.equal(observation(model({op:'not',operand:fact()}),snap([f('F','F')])).assertion,'T');
});
test('REG16 incomplete domains and local quantifier semantics',()=>{
  assert.equal(quantified('forall',[],true),'T');assert.equal(quantified('exists',[],true),'F');
  assert.equal(quantified('forall',[],false),'U');assert.equal(quantified('exists',[],false),'U');
  assert.equal(quantified('forall',['F'],false),'F');assert.equal(quantified('exists',['T'],false),'T');
  const m=model({op:'exists',variable:'y',concept:'C',body:fact('y')});
  assert.equal(observation(m,snap([f('F','T')],[],false)).assertion,'T');
  assert.equal(observation(m,snap([f('F','F')],[],false)).assertion,'U');
  const r=evaluateOpenWorld(m,snap([],[],false,[]));assert.deepEqual(r.observations,[]);assert.deepEqual(r.incompleteBranches,['branch']);assert.equal(r.strictGate,'blocked');
});
test('REG16 guard and exception independent, no auto-permission',()=>{
  const m=model();m.branches[0].when=fact('x');m.branches[0].unless={op:'fact',fact:'G',bindings:{role:'x'}};
  for(const [a,b,scope] of [['F','T','outside-slice'],['U','T','unknown'],['T','T','exception-documented'],['T','U','unknown'],['T','F','applicable']]){
    const r=evaluateOpenWorld(m,snap([f('F',a),f('G',b)]));
    assert.equal(r.observations[0].scope,scope);assert.equal(r.observations[0].assertion,scope==='applicable'?'T':'U');assert.equal(r.claim,'synthetic-factual-observation-only');
  }
});
test('REG16 invalid types, free variable, shadow binder, contradiction and missing inventory fail closed',()=>{
  assert.throws(()=>validateModel(model(fact('unbound'))),/free or ill-typed/);
  assert.throws(()=>validateModel(model({op:'exists',variable:'x',concept:'C',body:fact()})),/duplicate lexical binder/);
  assert.throws(()=>evaluateOpenWorld(model(),snap([f('F','T'),f('F','F')])),/contradictory/);
  assert.throws(()=>evaluateOpenWorld(model(),snap([f('F','T','not-in-domain')])),/typed domain/);
  const m=model();m.exclusiveFacts=[['F','G']];assert.throws(()=>evaluateOpenWorld(m,snap([f('F','T'),f('G','T')])),/mutually exclusive/);
  const s=snap();delete s.domains.C;assert.throws(()=>evaluateOpenWorld(model(),s),/domain inventory/);
});
test('REG16 synthetic calendar bounds, missing/reverse dates and unapproved policy',()=>{
  const expr={op:'elapsedDays',start:{event:'START',bindings:{role:'x'}},end:{event:'END',bindings:{role:'x'}},maxDays:90,policy:'synthetic-calendar-days-v1'};
  const m=model(expr),ev=(event,date)=>({event,bindings:{role:'e'},date});
  for(const [end,v] of [['2026-04-01','T'],['2026-04-02','F'],['2025-12-31','U']]){
    assert.equal(observation(m,snap([],[ev('START','2026-01-01'),ev('END',end)])).assertion,v);
  }
  assert.equal(observation(m,snap([],[ev('START','2026-01-01')])).assertion,'U');
  assert.throws(()=>evaluateOpenWorld(m,snap([],[ev('START','2026-02-30')])),/invalid event date/);
  assert.throws(()=>validateModel(model({...expr,policy:'legal-days'})),/unapproved/);
});
test('REG16 six source-linked models, 30 synthetic cases; historical models preserved',()=>{
  const r=check();assert.deepEqual(r.resolutions.map(x=>[x.models,x.syntheticCases,x.historicalModelCases,x.strictGate]),[[3,15,766,'blocked'],[3,15,215,'blocked']]);
});
test('REG16 versioned semantic YAML does not claim promotion or native executable compliance',()=>{
  const root=resolve('examples/regulatory-experimental');
  for(const n of [16,17]){
    const dir=join(root,'rc-'+n+'-2025','models');
    for(const file of readdirSync(dir)){
      const a=parse(readFileSync(join(dir,file),'utf8'));
      assert.equal(a.apiVersion,'sbvr-experimental/v1');assert.equal(a.metadata.status,'draft');assert.ok(file.startsWith('br-bcb-cmn-rc-2025-'+String(n).padStart(3,'0')+'--'));
      assert.equal(a.spec.strictGate,'blocked');assert.equal(a.spec.reviewStatus,'pending');assert.equal(a.spec.claim,'synthetic-factual-observation-only');assert.ok(a.spec.target.digest.startsWith('sha256:'));
    }
  }
});

test('REG16 registered YAML can evaluate a synthetic snapshot, rejects unregistered path',()=>{
  const root=resolve('examples/regulatory-experimental'),dir=join(root,'rc-16-2025','models'),file=readdirSync(dir)[0];
  const a=parse(readFileSync(join(dir,file),'utf8')),c=a.spec.cases.find(c=>!c.expectedError),tmp=mkdtempSync(join(tmpdir(),'reg16-registered-'));
  try{
    const snapshot=join(tmp,'snapshot.json');writeFileSync(snapshot,JSON.stringify({domains:c.domains,facts:c.facts,events:c.events}));
    const r=evaluateRegistered('rc-16-2025/models/'+file,snapshot);
    assert.deepEqual(r.result.observations,c.expected);assert.equal(r.result.strictGate,'blocked');
    assert.throws(()=>evaluateRegistered(snapshot,snapshot),/registered/);
  }finally{rmSync(tmp,{recursive:true,force:true});}
});
