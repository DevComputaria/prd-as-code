import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {stringify} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {hash,readLock} from '../regulatory-v2/gates.mjs';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url));
export const sourcePin=Object.freeze({repository:'DevComputaria/LexFlow',revision:'cd6fd163d7c26f2849d5a3e0afc352e3cdce02a6',lockPath:'semantic/reg15/revision-lock.json',lockSha256:'01ded8772d0b51e64ce2e3ed1113e0bba402aed91c3c88c88b562eb3e1c3a353'});
export const basePin=Object.freeze({repository:'DevComputaria/prd-as-code',revision:'788066cfae09463ec3cbbd3db45bf43330266e33',locks:{16:'c0528f3ab05c60c76b4138826ad131400f363bf1975fb3da1dccbdd2ad7c1182',17:'901ecdd47abda4bce6721415440c7b78a9c10a29b5d92e30a85896e4d6c6cbe2'}});
const expected={16:{partial:126,structures:3,relations:29,questions:16,req:97,cases:766},17:{partial:33,structures:0,relations:24,questions:13,req:44,cases:215}};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0}),compact=x=>JSON.stringify(x)+'\n';
const fromJson=b=>JSON.parse(b.toString()),read=f=>readFileSync(join(work,f));
const loc=n=>join(work,'rc-'+n+'-2025');
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const git=(repo,rev,path)=>execFileSync('git',['-C',repo,'show',rev+':'+path],{maxBuffer:16*1024*1024});
const pins=(b,d,l)=>{assert.equal(hash(b),d,'Hash mismatch: '+l);return b;};
const originals={16:['RC16-art-2-caput-base','RC16-art-19-caput-base','RC16-art-24-caput-base'],17:[]};
export function verifyInput(n,lockBytes,sourceBytes,repo){
  const lock=fromJson(pins(lockBytes,sourcePin.lockSha256,'REG15 revision lock')),r=lock.resolutions.find(x=>x.resolution===n),e=expected[n];
  assert.equal(lock.schemaVersion,'lexflow-structural-review-lock/v1');assert.ok(r);assert.ok(e);
  const src=fromJson(pins(sourceBytes,r.sha256,'REG15 structure/review'));assert.equal(src.schemaVersion,'lexflow-structural-review/v1');
  assert.equal(src.resolution,n);assert.equal(src.sourceRevision,lock.sourceRevision);assert.equal(src.strictGate,'blocked');assert.equal(src.reviewStatus,'pending');assert.equal(src.operationalEvidence,'not-collected');
  assert.equal(src.residualMatrix.length,e.partial);assert.equal(src.compoundReferences.length,e.structures);
  assert.equal(src.normativeRelations.length,e.relations);assert.deepEqual(src.counts,r.counts);
  same(src.compoundReferences.map(x=>x.candidateId),originals[n]);
  assert.equal(new Set(src.residualMatrix.map(x=>x.candidateId)).size,e.partial);
  if(repo){
    assert.deepEqual(git(repo,sourcePin.revision,sourcePin.lockPath),lockBytes);
    assert.deepEqual(git(repo,sourcePin.revision,r.path),sourceBytes);
    for(const [path,sha] of Object.entries(src.sourcePins))assert.deepEqual(pins(git(repo,sourcePin.revision,path),sha,path),git(repo,src.sourceRevision,path));
  }
  return {src,r};
}
function baseCoverage(n){
  const folder=resolve(work,'../regulatory-coverage-complete','rc-'+n+'-2025'),l=fromJson(pins(readFileSync(join(folder,'coverage-lock.json')),basePin.locks[n],'REG14 coverage lock'));
  const report=fromJson(pins(readFileSync(join(folder,'coverage-report.json')),l.coverageReportSha256,'REG14 report'));
  return {l,report};
}
export function project(n,input,model,contract,coverage){
  const {src}=input,e=expected[n],lock=readLock(n),by=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a])),fragments=new Map(lock.fragments.map(f=>[f.id,f])),idx=contract.indexes.get(n);
  assert.deepEqual(src.act,idx.act);assert.deepEqual(src.normativeRelations,lock.contextRelations);
  const qBy=new Map(lock.ambiguities.map(q=>[q.id,q.prdId])),reqBy=new Map(lock.requirements.map(r=>[r.id,r]));
  const allByReq=new Map();for(const s of model.scenarios)for(const t of s.tags.filter(x=>x.startsWith('@requirement_'))){const id=t.slice(13);const list=allByReq.get(id)??[];list.push(s.id);allByReq.set(id,list);}
  const native=(id,kind)=>{const a=by.get(id);assert.equal(a?.artifact.kind,kind,'Missing/wrong native target '+id);return {ref:id,kind,digest:a.digest};};
  const locator=s=>{const f=fragments.get(s.fragmentId);assert.ok(f,'Unknown source fragment');assert.equal(s.sourceLocator,f.sourceLocator);assert.equal(s.sourceTextSha256,f.sourceTextSha256);};
  function checkRow(r){
    const c=idx.byId.get(r.candidateId);assert.equal(c?.canonicalName,r.canonicalName);
    locator(r.source);
    const id='BR-'+r.candidateId,a=by.get(id)?.artifact,s=a?.spec;
    assert.equal(a?.kind,'BusinessRule');assert.equal(s.profile,'sbvr-typed/v2');
    assert.equal(s.review.status,'pending');assert.equal(s.review.completeness,r.formalizationStatus);
    assert.equal(s.modality,r.modality);assert.equal(s.scopeKind,r.scopeKind);assert.equal(s.sourceIdentity.sourceLocator,r.source.sourceLocator);
    assert.equal(s.sourceIdentity.sourceTextSha256,r.source.sourceTextSha256);assert.deepEqual(s.temporal,r.temporal);
    assert.deepEqual(s.applicability,{conditionText:r.condition.text,conditionRefs:r.condition.refs,exceptionRefs:r.condition.exceptionRefs});
    same(s.review.questionRefs,r.questionRefs.map(q=>qBy.get(q)));
    assert.equal(r.reviewStatus,'pending');assert.equal(r.promotion,'blocked');
    return {a,s,target:native(id,'BusinessRule')};
  }
  const typed=model.artifacts.filter(a=>a.artifact.kind==='BusinessRule'&&a.artifact.spec.profile==='sbvr-typed/v2');
  same(typed.filter(a=>a.artifact.spec.review.completeness==='partial').map(a=>a.artifact.spec.sourceIdentity.identifier),src.residualMatrix.map(r=>r.candidateId));
  same(typed.filter(a=>!a.artifact.spec.formulation).map(a=>a.artifact.spec.sourceIdentity.identifier),src.compoundReferences.map(r=>r.candidateId));
  const records=src.compoundReferences.map(r=>{
    const {s,target}=checkRow(r);assert.ok(!s.formulation);assert.equal(r.formula,null);assert.equal(r.executable,false);assert.deepEqual(r.limitations,s.review.limitations);
    const edges=r.edges.map(edge=>{const t=checkRow(edge.target);assert.equal(edge.nonExecutable,true);
      return {relation:edge.relation,sourceBasis:edge.basis,nonExecutable:true,target:t.target,targetModality:edge.target.modality,targetCondition:edge.target.condition,targetQuestionRefs:edge.target.questionRefs.map(q=>qBy.get(q))};});
    if(r.representation==='normative-reference'){assert.equal(edges.length,0);assert.equal(r.corpusReference.catalogSha256,lock.sourceLock.lexflow.normativeSha256);}
    else {assert.equal(r.corpusReference,null);assert.equal(r.representation,'governing-context');}
    assert.equal(r.recordName,canonical(idx.act,[r.source.fragmentId],'auditoria','estrutura composta '+r.source.fragmentId,'lexflow-reg15',r.candidateId,contract.g));
    return {apiVersion:'regulatory-structure/v1',kind:'NonExecutableRuleReference',metadata:{name:r.recordName,status:'draft'},spec:{sourcePin,sourceRecord:r.candidateId,canonicalCandidate:r.canonicalName,target,source:r.source,representation:r.representation,reason:r.reason,condition:r.condition,modality:r.modality,temporal:r.temporal,questionRefs:r.questionRefs.map(q=>native(qBy.get(q),'OpenQuestion')),corpusReference:r.corpusReference,edges,formula:null,executable:false,strictGate:'blocked',reviewStatus:'pending'}};
  });
  const matrix=src.residualMatrix.map(r=>{
    const {s,target}=checkRow(r);assert.ok(s.formulation);assert.equal(r.executableCompliance,false);assert.deepEqual(s.review.limitations,r.remainingLimitations);
    for(const x of r.auditSources)locator(x);
    const direct=lock.requirements.filter(q=>q.candidateIds.includes(r.candidateId));
    const linkedLegacy=lock.requirements.filter(q=>!q.candidateIds.includes(r.candidateId)&&q.legacyRuleIds.some(id=>lock.candidates.find(c=>c.candidateId===r.candidateId).legacyRuleIds.includes(id))&&q.sourceFragments.includes(r.source.fragmentId));
    return {recordName:r.recordName,candidateId:r.candidateId,canonicalCandidate:r.canonicalName,target,source:r.source,
      questionRefs:r.questionRefs.map(q=>native(qBy.get(q),'OpenQuestion')),categoryActions:r.actions,remainingLimitations:r.remainingLimitations,reg12Disposition:r.reg12Disposition,
      directRequirements:direct.map(q=>({target:native(q.id,'Requirement'),modelScenarioRefs:allByReq.get(q.id)??[]})),
      legacyContextRequirements:linkedLegacy.map(q=>({target:native(q.id,'Requirement'),relation:'context-only-not-equivalence'})),
      reviewStatus:'pending',strictGate:'blocked',operationalEvidence:'not-collected'};
  });
  assert.equal(coverage.report.directRequirements,e.req);assert.equal(coverage.report.modelCases,e.cases);
  assert.equal(new Set(model.scenarios.flatMap(s=>s.tags.filter(t=>t.startsWith('@requirement_')).map(t=>t.slice(13)))).size,e.req);
  assert.equal(model.artifacts.filter(x=>x.artifact.kind==='OpenQuestion'&&x.artifact.spec.blocking).length,e.questions);
  assert.equal(model.artifacts.filter(x=>x.artifact.kind==='Evidence').length,0);
  const reviews=model.artifacts.filter(a=>a.artifact.kind==='ReviewRecord');assert.equal(reviews.length,n===17?2:0);
  for(const a of reviews)for(const t of a.artifact.spec.targets)assert.equal(by.get(t.ref)?.digest,t.digest);
  // Derived review sidecars do not enter product/ and therefore cannot be executed as rules.
  return {records,matrix,relations:src.normativeRelations,report:{resolution:n,structureRecords:records.length,partialReviewRecords:matrix.length,normativeRelations:src.normativeRelations.length,questions:e.questions,directRequirements:e.req,modelCases:e.cases,reviewRecords:reviews.length,strict:'blocked',operationalEvidence:'not-collected',nativeArtifactChanges:0,counts:src.counts}};
}
function save(path,content,generate){
  if(generate&&!existsSync(path)){mkdirSync(dirname(path),{recursive:true});writeFileSync(path,content,{flag:'wx'});}
  else assert.equal(readFileSync(path,'utf8'),content,'Stale projection: '+path);
}
function evaluate(n,repo,generate,contract){
  const input=verifyInput(n,read('source/revision-lock.json'),read('source/rc'+n+'-structure-review.json'),repo),coverage=baseCoverage(n),tmp=mkdtempSync(join(tmpdir(),'prd-reg15-'));
  try{
    const out=join(tmp,'reg14');reg14(n,out);const svc=services(out),v=svc.validate(false);
    assert.equal(v.valid,true);assert.equal(svc.validate(true).valid,false);assert.equal(svc.testModel(v.model).tests.length,expected[n].cases);
    const p=project(n,input,v.model,contract,coverage),folder=loc(n),files=[];
    for(const rec of p.records)files.push({path:'structure/'+rec.metadata.name+'.yaml',bytes:yaml(rec)});
    files.push({path:'residual-matrix.json',bytes:compact(p.matrix)},{path:'normative-relations.json',bytes:json(p.relations)},{path:'report.json',bytes:json(p.report)});
    for(const f of files)save(join(folder,f.path),f.bytes,generate);
    if(p.records.length)same(readdirSync(join(folder,'structure')),p.records.map(r=>r.metadata.name+'.yaml'));
    const manifest={schemaVersion:'regulatory-structural-review-lock/v1',sourcePin,basePin,resolution:n,sourceSha256:input.r.sha256,files:Object.fromEntries(files.map(f=>[f.path,hash(f.bytes)]))};
    save(join(folder,'projection-lock.json'),json(manifest),generate);
    return p.report;
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function check(repo,generate=false){
  assert.ok(!generate||repo,'Pinned LexFlow source required');const contract=readContract();
  return {sourceVerification:repo?'external-pinned-git':'offline-pinned-snapshot',resolutions:[16,17].map(n=>evaluate(n,repo,generate,contract))};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,repo]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(repo)));
  else if(mode==='--generate'&&repo)console.log(json(check(repo,true)));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW');
}
