import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve,dirname,relative,sep,isAbsolute} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {evaluateOpenWorld,validateModel} from '../../dist/domain/sbvr-experimental.js';
import {hash,readLock} from '../regulatory-v2/gates.mjs';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url)),json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0});
const read=p=>readFileSync(join(work,p)),parseJson=b=>JSON.parse(b.toString()),same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
export const sourcePin={repository:'DevComputaria/LexFlow',revision:'cd6fd163d7c26f2849d5a3e0afc352e3cdce02a6',catalogSha256:{16:'471c8b04b724adbe998ccf0610331212e81066c412f58d3fd998ec2008cc0dd7',17:'16a3a16bfb7b2304290b1854e07856d191aeefcec03b43d105767956fe06f11d'},reg15LockSha256:'01ded8772d0b51e64ce2e3ed1113e0bba402aed91c3c88c88b562eb3e1c3a353'};
const basePins={16:'08d9ec4411989d33779566120e2299ab4ddab47c4aa00058917c951e47872ffc',17:'0133731b4037aa962e5d4677dfcd45544f36d4a871467340b6d251cf5ed98e01'};
const expected={16:['RC16-art-4-par-1-base','RC16-art-5-par-2-base','RC16-art-6-inc-II-base'],17:['RC17-art-3-caput-base','RC17-art-5-caput-base','RC17-art-10-inc-II-base']};
const git=(repo,rev,path)=>execFileSync('git',['-C',repo,'show',rev+':'+path],{maxBuffer:16*1024*1024});
const baseDir=n=>resolve(work,'../regulatory-structural-review','rc-'+n+'-2025');
export function verifySource(n,repo){
  const d=baseDir(n),bytes=readFileSync(join(d,'projection-lock.json'));assert.equal(hash(bytes),basePins[n]);const p=parseJson(bytes);
  assert.equal(p.sourcePin.revision,sourcePin.revision);assert.equal(p.sourcePin.lockSha256,sourcePin.reg15LockSha256);
  const matrixBytes=readFileSync(join(d,'residual-matrix.json'));assert.equal(hash(matrixBytes),p.files['residual-matrix.json']);
  const matrix=new Map(parseJson(matrixBytes).map(x=>[x.candidateId,x]));
  if(repo){
    const l=git(repo,sourcePin.revision,'semantic/reg15/revision-lock.json');
    assert.equal(hash(l),sourcePin.reg15LockSha256);
    const c=git(repo,sourcePin.revision,'semantic/catalogs/reg12/rc'+n+'-sbvr.yaml');assert.equal(hash(c),sourcePin.catalogSha256[n]);
    const s=parse(c.toString()),source=new Map(s.formulations.map(f=>[f.candidateId,f]));
    return {matrix,source,s};
  }
  return {matrix};
}
function walk(expr){
  if(!expr)return [];
  if(expr.op==='fact')return [expr.fact];
  if(expr.op==='elapsedDays')return [];
  if(expr.op==='not')return walk(expr.operand);
  if(expr.op==='implies')return [...walk(expr.antecedent),...walk(expr.consequent)];
  if(expr.op==='forall'||expr.op==='exists')return walk(expr.body);
  return expr.operands.flatMap(walk);
}
function nativeFacts(expr){
  if(!expr)return [];
  if(expr.op==='fact')return [expr.factRef];
  if(expr.op==='not')return nativeFacts(expr.operand);
  if(expr.op==='implies')return [...nativeFacts(expr.antecedent),...nativeFacts(expr.consequent)];
  return expr.operands.flatMap(nativeFacts);
}
export function verifyPilot(n,pilot,base,context,contract,phase='prd-reg16-experimental'){
  const {cases,...model}=pilot;validateModel(model);
  assert.equal(cases.length,5);assert.equal(new Set(cases.map(c=>c.id)).size,cases.length);assert.ok(pilot.limitations?.length);
  const id='BR-'+pilot.candidateId,byId=new Map(base.artifacts.map(a=>[a.artifact.metadata.id,a])),target=byId.get(id);
  assert.equal(target?.artifact.kind,'BusinessRule');const s=target.artifact.spec;assert.equal(s.review.completeness,'partial');assert.equal(s.review.status,'pending');
  const residual=context.matrix.get(pilot.candidateId);assert.equal(residual.target.digest,target.digest);
  const f=s.formulation,refs=[...new Set([...nativeFacts(f.assertion),...nativeFacts(f.when),...nativeFacts(f.unless)])];
  same(Object.keys(model.predicates).map(id=>'FACT-RC'+n+'-'+id),refs);
  same(new Set(model.branches.flatMap(b=>[...walk(b.when),...walk(b.unless),...walk(b.assertion)])),Object.keys(model.predicates));
  for(const [id,signature] of Object.entries(model.predicates)){
    const fact=byId.get('FACT-RC'+n+'-'+id)?.artifact;
    assert.equal(fact?.kind,'FactType');
    assert.deepEqual(signature,Object.fromEntries(fact.spec.roles.map(r=>[r.name,r.conceptRef.replace('TERM-RC'+n+'-','')])));
    if(context.s)assert.deepEqual(signature,context.s.vocabulary.typedFactTypes[id].roles);
  }
  for(const t of model.types)assert.equal(byId.get('TERM-RC'+n+'-'+t)?.artifact.kind,'Term');
  if(context.source){const r=context.source.get(pilot.candidateId);assert.equal(r.formalizationStatus,'partial');assert.deepEqual(s.review.limitations,r.limitations);}
  const results=cases.map(c=>{
    const snapshot={domains:c.domains,facts:c.facts,events:c.events};
    if(c.expectedError){assert.throws(()=>evaluateOpenWorld(model,snapshot),e=>e.message.includes(c.expectedError));return {id:c.id,rejected:c.expectedError,strictGate:'blocked'};}
    const observed=evaluateOpenWorld(model,snapshot);
    assert.deepEqual(observed.observations,c.expected,pilot.candidateId+'/'+c.id);
    assert.deepEqual(observed.incompleteBranches,c.expectedIncompleteBranches);
    assert.equal(observed.strictGate,'blocked');return {id:c.id,...observed};
  });
  const idx=contract.indexes.get(n),alias=idx.byId.get(pilot.candidateId),name=canonical(idx.act,alias.fragmentRefs,'regra',pilot.title,phase,pilot.candidateId,contract.g);
  return {file:'models/'+name+'.yaml',artifact:{apiVersion:'sbvr-experimental/v1',kind:'ExperimentalRuleModel',metadata:{name,status:'draft'},spec:{sourcePin,sourceCandidate:pilot.candidateId,canonicalCandidate:alias.canonicalName,target:{ref:id,digest:target.digest},sourceLocator:s.sourceIdentity.sourceLocator,sourceTextSha256:s.sourceIdentity.sourceTextSha256,
    modality:s.modality,reviewStatus:'pending',strictGate:'blocked',originalLimitations:s.review.limitations,questionRefs:s.review.questionRefs,model,cases,claim:'synthetic-factual-observation-only'}},results};
}
function save(path,content,generate){if(generate&&!existsSync(path)){mkdirSync(dirname(path),{recursive:true});writeFileSync(path,content,{flag:'wx'});}else assert.equal(readFileSync(path,'utf8'),content,'Stale artifact: '+path);}
export function check(repo,generate=false){
  assert.ok(!generate||repo,'External pinned LexFlow source required');
  const c=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg16-'));try{
    return {sourceVerification:repo?'external-pinned-git':'offline-native-snapshot',resolutions:[16,17].map(n=>{
      const basePath=join(tmp,'reg14-'+n);reg14(n,basePath);const svc=services(basePath),v=svc.validate(false);
      assert.equal(v.valid,true);assert.equal(svc.validate(true).valid,false);
      const context=verifySource(n,repo),pilots=parseJson(read('rc'+n+'-pilots.json'));same(pilots.map(p=>p.candidateId),expected[n]);
      const outputs=pilots.map(p=>verifyPilot(n,p,v.model,context,c)),folder=join(work,'rc-'+n+'-2025');
      const files=Object.fromEntries(outputs.map(o=>[o.file,yaml(o.artifact)]));
      for(const [path,bytes] of Object.entries(files))save(join(folder,path),bytes,generate);
      same(readdirSync(join(folder,'models')),Object.keys(files).map(p=>p.slice(7)));
      const report={schemaVersion:'regulatory-experimental-report/v1',sourcePin,resolution:n,models:outputs.length,syntheticCases:outputs.reduce((s,o)=>s+o.results.length,0),historicalModelCases:svc.testModel(v.model).tests.length,
        reviewStatus:'pending',strictGate:'blocked',operationalEvidence:'not-collected',results:outputs.map(o=>({candidateId:o.artifact.spec.sourceCandidate,target:o.artifact.spec.target,results:o.results}))};
      save(join(folder,'report.json'),json(report),generate);
      const lock={schemaVersion:'regulatory-experimental-lock/v1',sourcePin,resolution:n,pilotsSha256:hash(read('rc'+n+'-pilots.json')),reportSha256:hash(json(report)),artifacts:Object.fromEntries(Object.entries(files).map(([p,b])=>[p,hash(b)]))};
      save(join(folder,'projection-lock.json'),json(lock),generate);
      return Object.fromEntries(Object.entries(report).filter(([k])=>k!=='results'));
    })};
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function evaluateRegistered(file,snapshotPath,root=work){
  const path=resolve(root,file),rel=relative(root,path);
  assert.ok(rel!=='..'&&!rel.startsWith('..'+sep)&&!isAbsolute(rel),'Model must be registered in this example');
  const m=/^rc-(16|17)-2025[\/](models[\/].+\.yaml)$/.exec(rel);assert.ok(m,'Expected a registered model path');
  const folder=join(root,'rc-'+m[1]+'-2025'),lock=JSON.parse(readFileSync(join(folder,'projection-lock.json'),'utf8')),bytes=readFileSync(path);
  assert.equal(hash(bytes),lock.artifacts[m[2]],'Registered model digest mismatch');
  const artifact=parse(bytes.toString());assert.equal(artifact.apiVersion,'sbvr-experimental/v1');assert.equal(artifact.metadata.status,'draft');assert.equal(artifact.spec.strictGate,'blocked');
  const snapshot=JSON.parse(readFileSync(resolve(snapshotPath),'utf8'));
  return {model:artifact.metadata.name,sourceCandidate:artifact.spec.sourceCandidate,result:evaluateOpenWorld(artifact.spec.model,snapshot)};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,repo,snapshotPath]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(repo)));
  else if(mode==='--generate'&&repo)console.log(json(check(repo,true)));
  else if(mode==='--evaluate'&&repo&&snapshotPath)console.log(json(evaluateRegistered(repo,snapshotPath)));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --evaluate REGISTERED_YAML SNAPSHOT_JSON');
}
