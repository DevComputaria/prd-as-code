import assert from 'node:assert/strict';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,cpSync,existsSync,mkdtempSync,rmSync,realpathSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,dirname,relative,sep,isAbsolute} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {services} from '../../dist/bootstrap.js';
import {analyzeDecision,evaluateDecision} from '../../dist/domain/decisions.js';
import {hash,readLock} from '../regulatory-v2/gates.mjs';
import {materialize as reg13,readContract,canonical,projectCases,structural} from '../regulatory-coverage/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url));
const oldWork=resolve(work,'../regulatory-coverage');
export const sourcePin=Object.freeze({repository:'DevComputaria/prd-as-code',revision:'1d71dc1a7ae5a04661807dfb52bf4b75abcc9883',
  baseLockSha256:{16:'3351ad371d3aafcdafae249806936a88728299bf0c445d49feb05506bbeb881c',17:'aab9666cb596948b059d49d6305abc2a3319e1464ed5116966f3966a138c21cb'}});
const expected={16:{requirements:97,historical:26,remaining:71,oldCases:127},17:{requirements:44,historical:20,remaining:24,oldCases:95}};
const json=x=>JSON.stringify(x,null,2)+'\n',compact=x=>JSON.stringify(x)+'\n',fromJson=b=>JSON.parse(b.toString());
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const read=f=>readFileSync(join(work,f));
const loc=n=>join(work,'rc-'+n+'-2025');
function baseInputs(n){
  const p=join(oldWork,'rc-'+n+'-2025'),lockBytes=readFileSync(join(p,'coverage-lock.json'));
  assert.equal(hash(lockBytes),sourcePin.baseLockSha256[n],'REG13 coverage lock changed');
  const lock=fromJson(lockBytes),indexBytes=readFileSync(join(p,'name-index.json')),reportBytes=readFileSync(join(p,'coverage-report.json'));
  assert.equal(hash(indexBytes),lock.nameIndexSha256);assert.equal(hash(reportBytes),lock.coverageReportSha256);
  return {lock,index:fromJson(indexBytes),report:fromJson(reportBytes)};
}
export function partition(n,source,blocked,baseReport){
  const e=expected[n],missing=baseReport.requirementsDetail.filter(x=>x.modelCoverage==='not-covered-by-direct-scenario').map(x=>x.id);
  assert.equal(missing.length,e.remaining);
  same([...source.map(r=>r.requirementId),...blocked.map(r=>r.requirementId)],missing);
  assert.equal(new Set([...source,...blocked].map(r=>r.requirementId)).size,missing.length);
  for(const r of blocked)assert.ok(r.reason?.trim());
  return missing;
}
function safeOutput(out){
  assert.ok(!existsSync(out),'Output directory must not exist');let p=resolve(out);while(!existsSync(p))p=dirname(p);
  const actual=resolve(realpathSync(p),relative(p,resolve(out))),rel=relative(realpathSync(resolve(work,'..')),actual);
  assert.ok(rel==='..'||rel.startsWith('..'+sep)||isAbsolute(rel),'Output cannot be inside examples');
}
function writeProduct(base,out,project){
  safeOutput(out);mkdirSync(out,{recursive:true});cpSync(join(base,'product'),join(out,'product'),{recursive:true});
  cpSync(join(base,'intent.config.yaml'),join(out,'intent.config.yaml'));
  for(const c of project.changes){const p=join(out,c.path);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,c.content,{flag:'wx'});}
}
function indexFor(n,model,contract,project,oldIndex){
  const g=contract.g,idx=contract.indexes.get(n),rows=structuredClone(oldIndex.entries),seen=new Set(rows.map(x=>x.originalId));
  const original=new Map(rows.map(x=>[x.originalId,x]));
  function accept(id,path,digest){
    if(original.has(id)){const r=original.get(id);assert.equal(r.path,path,'Historical name path drift');assert.equal(r.digest,digest,'Historical name digest drift');return;}
    const t=project.identities.get(id);assert.ok(t,'Unknown new model identity '+id);
    const canonicalName=canonical(idx.act,t.fragmentRefs,t.kind,t.purpose,t.namespace,t.identityKey,g);
    assert.equal(canonicalName,t.canonicalName);assert.ok(id.endsWith(canonicalName));
    assert.ok(!seen.has(id),'Duplicate new ID');seen.add(id);
    rows.push({canonicalName,originalId:id,identityKey:t.identityKey,namespace:t.namespace,kind:t.kind,purpose:t.purpose,fragmentRefs:t.fragmentRefs,path,digest,lexflowAliases:[]});
  }
  const checked=new Set();
  function register(id,path,digest=null){assert.ok(!checked.has(id),'Duplicate model ID '+id);checked.add(id);accept(id,path,digest);}
  for(const x of model.artifacts){const a=x.artifact;register(a.metadata.id,x.path,x.digest);
    if(a.kind==='Decision'){for(const r of a.spec.rules)register(r.id,x.path);for(const c of a.spec.cases)register(c.id,x.path);}}
  for(const s of model.scenarios)register(s.id,s.file);
  same(checked,seen);assert.equal(new Set(rows.map(x=>x.canonicalName)).size,rows.length);
  rows.sort((a,b)=>a.canonicalName<b.canonicalName?-1:a.canonicalName>b.canonicalName?1:0);
  return {schemaVersion:'prd-regulatory-name-index/v1',act:oldIndex.act,actKey:oldIndex.actKey,sourcePin:oldIndex.sourcePin,priorCoveragePin:sourcePin,baseNameIndexSha256:hash(compact(oldIndex)),total:rows.length,deltaCount:rows.length-oldIndex.entries.length,entries:rows.filter(r=>!original.has(r.originalId))};
}
export function checkMutations(spec){
  // Reject omitted input, overlap and gap in every new decision table.
  const first=spec.cases[0];assert.ok(first);
  const omitted={...first.input};delete omitted[spec.inputs[0].name];assert.throws(()=>evaluateDecision(spec,omitted),e=>e.code==='INVALID_INPUT');
  const wrong={...first.input,[spec.inputs[0].name]:'__UNKNOWN_NOT_DECLARED__'};
  assert.throws(()=>evaluateDecision(spec,wrong),e=>e.code==='INVALID_INPUT');
  const hit=evaluateDecision(spec,first.input).ruleId;
  const matching=spec.rules.find(x=>x.id===hit);
  const gap={...spec,rules:spec.rules.filter(r=>r.id!==hit)};
  assert.throws(()=>evaluateDecision(gap,first.input),e=>e.code==='DECISION_GAP');
  const overlap={...spec,rules:[...spec.rules,{...matching,id:'DROW-MUTATION'}]};
  assert.throws(()=>evaluateDecision(overlap,first.input),e=>e.code==='DECISION_OVERLAP');
  return ['omitted-input','invalid-domain','missing-row','overlapping-row'];
}
function compile(n,base,out,project,contract,lock,previous,blocked,source){
  writeProduct(base,out,project);
  const baseSvc=services(base),before=baseSvc.load(),svc=services(out),v=svc.validate(false),e=expected[n];
  assert.equal(v.valid,true,JSON.stringify(v.model.diagnostics.filter(d=>d.severity==='error')));
  assert.equal(svc.validate(true).valid,false,'Strict gate unexpectedly passed');
  const after=new Map(v.model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  for(const a of before.artifacts)assert.equal(after.get(a.artifact.metadata.id)?.digest,a.digest,'Historical artifact changed');
  const oldRun=baseSvc.testModel(before),run=svc.testModel(v.model);
  assert.ok(run.passed);assert.deepEqual(run.unboundScenarios,[]);assert.equal(oldRun.tests.length,e.oldCases);
  const newCases=project.coverage.reduce((sum,x)=>sum+x.cases,0);
  assert.equal(run.tests.length,e.oldCases+newCases);assert.equal(v.model.artifacts.length,before.artifacts.length+source.length);
  const testBy=new Map(run.tests.map(t=>[t.id,t]));for(const t of oldRun.tests)assert.deepEqual(testBy.get(t.id),t,'Historical case changed');
  const decisionMutations=[];
  for(const c of project.coverage){
    for(const id of c.caseIds){const t=testBy.get(id);assert.ok(t?.passed&&t.decision===c.decisionId);}
    const spec=after.get(c.decisionId).artifact.spec;
    assert.equal(analyzeDecision(spec).status,'valid');
    decisionMutations.push({requirementId:c.requirementId,decisionId:c.decisionId,rejected:checkMutations(spec)});
  }
  const direct=new Set(v.model.scenarios.flatMap(s=>s.tags.filter(t=>t.startsWith('@requirement_')).map(t=>t.slice(13))));
  assert.equal(direct.size,e.historical+source.length);
  const rows=structural(n,v.model,lock),priorBy=new Map(previous.report.newDecisionCoverage.map(c=>[c.requirementId,c])),nextBy=new Map(project.coverage.map(c=>[c.requirementId,c]));
  const requirements=rows.map(r=>{
    const c=nextBy.get(r.id)??priorBy.get(r.id),known=c?new Set(c.acceptanceRefs):null;
    return {...r,modelCoverage:direct.has(r.id)?'direct-scenario-model':'not-covered-by-direct-scenario',
      acceptanceRefsLinkedToModelSlice:known?[...known].sort((a,b)=>a-b):null,
      acceptanceRefsNotLinkedToModelSlice:known?Array.from({length:r.acceptanceCount},(_,i)=>i+1).filter(i=>!known.has(i)):Array.from({length:r.acceptanceCount},(_,i)=>i+1),
      fullAcceptanceVerified:false,modelScope:c?.rationale??(direct.has(r.id)?'Historical decision slice; criterion-level coverage not asserted.':blocked.find(b=>b.requirementId===r.id)?.reason),operationalEvidence:'not-collected'};
  });
  const reviews=v.model.artifacts.filter(a=>a.artifact.kind==='ReviewRecord');
  for(const a of reviews)for(const t of a.artifact.spec.targets)assert.equal(after.get(t.ref)?.digest,t.digest);
  assert.equal(v.model.artifacts.filter(a=>a.artifact.kind==='Evidence').length,0);
  const index=indexFor(n,v.model,contract,project,previous.index);
  const report={schemaVersion:'regulatory-coverage-complete/v1',resolution:n,scope:'Direct finite decision-model triage and specification integrity only; not service or compliance execution',sourcePin,
    requirements:e.requirements,priorDirectRequirements:e.historical,newDirectRequirements:source.length,directRequirements:direct.size,withoutDirectScenario:e.requirements-direct.size,
    priorModelCases:e.oldCases,newCases,modelCases:run.tests.length,structuralChecks:rows.length,structuralMutations:rows.length,
    decisionMutations:decisionMutations.reduce((s,x)=>s+x.rejected.length,0),reviewRecords:reviews.length,strict:'blocked',operationalEvidence:'not-collected',nameCount:index.total,
    requirementsDetail:requirements,newDecisionCoverage:project.coverage,decisionMutationDetail:decisionMutations,blocked};
  return {index,report};
}
function save(path,content,generate){if(generate&&!existsSync(path)){mkdirSync(dirname(path),{recursive:true});writeFileSync(path,content,{flag:'wx'});}else assert.equal(readFileSync(path,'utf8'),content,'Stale generated artifact '+path);}
function evaluate(n,contract,generate=false,output=null){
  const tmp=mkdtempSync(join(tmpdir(),'prd-reg14-'));
  try{
    const base=join(tmp,'reg13');reg13(n,base);const previous=baseInputs(n),source=fromJson(read('rc'+n+'-cases.json')),blocked=fromJson(read('rc'+n+'-blocked.json'));
    partition(n,source,blocked,previous.report);
    const lock=readLock(n),m=services(base).load(),counts={...expected[n],newRequirements:source.length,newCases:source.reduce((a,r)=>a+r.cases.length,0)};
    const project=projectCases(n,contract,m,lock,source,{namespace:'prd-reg14',counts});
    const out=output??join(tmp,'reg14'),{index,report}=compile(n,base,out,project,contract,lock,previous,blocked,source);
    const folder=loc(n);
    for(const c of project.changes)save(join(folder,'delta',c.path.slice(8)),c.content,generate);
    const inventory=d=>readdirSync(d,{withFileTypes:true}).flatMap(e=>{assert.ok(e.isFile()||e.isDirectory());return e.isFile()?[e.name]:inventory(join(d,e.name)).map(f=>e.name+'/'+f);});
    if(project.changes.length)same(inventory(join(folder,'delta')),project.changes.map(c=>c.path.slice(8)));
    save(join(folder,'name-index.json'),compact(index),generate);save(join(folder,'coverage-report.json'),json(report),generate);
    const manifest={schemaVersion:'regulatory-coverage-complete-lock/v1',sourcePin,resolution:n,caseSourceSha256:hash(read('rc'+n+'-cases.json')),blockedSourceSha256:hash(read('rc'+n+'-blocked.json')),
      nameIndexSha256:hash(compact(index)),coverageReportSha256:hash(json(report)),delta:Object.fromEntries(project.changes.map(c=>[c.path,hash(c.content)]))};
    save(join(folder,'coverage-lock.json'),json(manifest),generate);
    return Object.fromEntries(Object.entries(report).filter(([k])=>!['requirementsDetail','newDecisionCoverage','decisionMutationDetail'].includes(k)));
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function check(generate=false){const c=readContract();return {resolutions:[16,17].map(n=>evaluate(n,c,generate))};}
export function materialize(n,out){assert.ok(expected[n]);return evaluate(n,readContract(),false,resolve(out));}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,a,b]=process.argv.slice(2);
  if(mode==='--check'&&!a)console.log(json(check()));
  else if(mode==='--generate'&&!a)console.log(json(check(true)));
  else if(mode==='--materialize'&&a&&b)console.log(json(materialize(Number(a),b)));
  else throw new Error('Usage: --check | --generate | --materialize 16|17 NEW_DIR');
}
