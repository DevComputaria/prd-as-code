import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,cpSync,existsSync,mkdtempSync,rmSync,realpathSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,dirname,relative,sep,isAbsolute} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {hash,root,readLock,verifyCases} from '../regulatory-v2/gates.mjs';
import {materialize as reg11Materialize,sourcePin as reg11Pin} from '../regulatory-formalization/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url));
export const sourcePin=Object.freeze({
  repository:'DevComputaria/LexFlow',revision:'c9698f6bf740ad1c40be73cf776f67396bdbc9dd',
  lockPath:'semantic/reg12/revision-lock.json',lockSha256:'c80c245327d96671e7a58ce89358f057f1157ae3cb3a68474fbcaea19d6329f5'
});
const expected={16:{reviewed:126,changed:5,terms:1,facts:6,questions:16,cases:20},17:{reviewed:33,changed:2,terms:0,facts:1,questions:13,cases:10}};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0});
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const pinned=(b,d,l)=>{assert.equal(hash(b),d,'Digest mismatch: '+l);return b;};
const read=name=>readFileSync(join(work,'source',name));
const git=(repo,rev,path)=>execFileSync('git',['-C',repo,'show',rev+':'+path],{maxBuffer:16*1024*1024});
const fromYaml=b=>parse(b.toString()),fromJson=b=>JSON.parse(b.toString());
const byCandidate=rows=>new Map(rows.map(r=>[r.candidateId,r]));
const strip=row=>Object.fromEntries(Object.entries(row).filter(([k])=>!['formula','formalizationStatus','limitations'].includes(k)));
const location=n=>join(work,'rc-'+n+'-2025');
const basePath=n=>join(work,'../regulatory-formalization','rc-'+n+'-2025','overlay-lock.json');

export function verifyInputs(n,lockBytes,deltaBytes,auditBytes){
  const e=expected[n];assert.ok(e);
  const lock=fromJson(pinned(lockBytes,sourcePin.lockSha256,'REG12 revision lock'));
  assert.equal(lock.schemaVersion,'lexflow-partial-review/v1');assert.equal(lock.revision,'reg12');
  const row=lock.resolutions.find(r=>r.resolution===n);assert.equal(row.baselineCommit,reg11Pin.revision);
  assert.equal(row.baselineLockSha256,reg11Pin.lockSha256);assert.equal(row.reviewStatus,'pending');assert.equal(row.promotion,'blocked');
  const delta=fromYaml(pinned(deltaBytes,row.deltaSha256,'REG12 delta')),audit=fromJson(pinned(auditBytes,row.auditSha256,'REG12 audit'));
  assert.equal(audit.length,e.reviewed);assert.equal(byCandidate(audit).size,e.reviewed);
  assert.equal(Object.keys(delta.concepts).length,e.terms);assert.equal(Object.keys(delta.factTypes).length,e.facts);assert.equal(Object.keys(delta.formulations).length,e.changed);
  same(Object.keys(delta.formulations),row.changes.map(r=>r.candidateId));
  same(Object.keys(delta.formulations),audit.filter(x=>x.disposition!=='retain-partial').map(r=>r.candidateId));
  for(const r of audit){
    assert.equal(r.statusBefore,'partial');assert.ok(r.reason.trim()&&r.sourceFragmentIds.length);
    assert.ok(['retain-partial','improve-partial'].includes(r.disposition));
    assert.ok(r.remainingLimitations.length&&r.limitationCategories.length);
    if(r.disposition==='improve-partial'){const f=delta.formulations[r.candidateId];assert.equal(f.completeness,'partial');assert.deepEqual(f.limitations,r.remainingLimitations);assert.ok(r.resolvedLimitations.length);}
    else assert.deepEqual(r.resolvedLimitations,[]);
  }
  return {row,delta,audit,lockBytes,deltaBytes,auditBytes};
}
function readInputs(n){return verifyInputs(n,read('revision-lock.json'),read('rc'+n+'-delta.yaml'),read('rc'+n+'-review.json'));}
export function verifyExternal(n,input,repo,baseLock){
  const {row,delta,audit,lockBytes,deltaBytes,auditBytes}=input,rev=sourcePin.revision;
  assert.deepEqual(git(repo,rev,sourcePin.lockPath),lockBytes);
  assert.deepEqual(git(repo,rev,row.deltaPath),deltaBytes);assert.deepEqual(git(repo,rev,row.auditPath),auditBytes);
  const b=pinned(git(repo,row.baselineCommit,row.baselinePath),row.baselineSha256,'REG11 catalog');
  assert.deepEqual(git(repo,rev,row.baselinePath),b);assert.equal(row.baselineSha256,baseLock.sourceResolution.catalogSha256);
  const bl=pinned(git(repo,row.baselineCommit,row.baselineLockPath),row.baselineLockSha256,'REG11 revision lock');
  assert.deepEqual(git(repo,rev,row.baselineLockPath),bl);
  const old=fromYaml(b),next=fromYaml(pinned(git(repo,rev,row.catalogPath),row.catalogSha256,'REG12 catalog'));
  assert.equal(old.source.catalogSha256,baseLock.sourceLock.lexflow.normativeSha256);
  const norm=pinned(git(repo,rev,old.source.catalogPath),old.source.catalogSha256,'normative source');
  assert.deepEqual(norm,git(repo,row.baselineCommit,old.source.catalogPath));
  for(const k of Object.keys(old).filter(k=>!['vocabulary','formulations','counts'].includes(k)))assert.deepEqual(next[k],old[k],k);
  const oldRows=byCandidate(old.formulations),newRows=byCandidate(next.formulations),a=byCandidate(audit);
  same(oldRows.keys(),newRows.keys());same([...oldRows.values()].filter(r=>r.formalizationStatus==='partial').map(r=>r.candidateId),a.keys());
  for(const [id,b] of oldRows){
    const c=newRows.get(id),f=delta.formulations[id];
    if(!f)assert.deepEqual(c,b);
    else {assert.deepEqual(strip(c),strip(b));assert.deepEqual(c.formula,f);assert.deepEqual(c.limitations,f.limitations);assert.equal(c.formalizationStatus,f.completeness);}
    if(n===17&&b.sourceFragment==='art-6-caput')assert.deepEqual(c,b);
  }
  for(const [k,v] of Object.entries(old.vocabulary)){
    if(k==='typedConcepts'||k==='typedFactTypes'){
      const add=delta[k==='typedConcepts'?'concepts':'factTypes'];assert.ok(Object.keys(add).every(id=>!(id in v)));assert.deepEqual(next.vocabulary[k],{...v,...add});
    }else assert.deepEqual(next.vocabulary[k],v);
  }
  assert.deepEqual(next.counts,row.counts);assert.deepEqual(next.counts,old.counts);
}
export function project(n,input,model,baseLock){
  const {row,delta,audit}=input,old=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  assert.equal(row.baselineSha256,baseLock.sourceResolution.catalogSha256);
  const oldPartial=model.artifacts.filter(a=>a.artifact.kind==='BusinessRule'&&a.artifact.spec.profile==='sbvr-typed/v2'&&a.artifact.spec.review.completeness==='partial');
  same(oldPartial.map(a=>a.artifact.spec.sourceIdentity.identifier),audit.map(x=>x.candidateId));
  const historical=readLock(n),term=id=>'TERM-RC'+n+'-'+id,fact=id=>'FACT-RC'+n+'-'+id;
  const sourceIdentity=id=>({system:'lexflow',identifier:'RC'+n+'/'+id,revision:sourcePin.revision});
  const artifact=(kind,id,title,spec)=>({apiVersion:'prd.devcomputaria/v1alpha1',kind,metadata:{id,title,status:'draft'},spec});
  const changes=[];
  function add(a,prior){const id=a.metadata.id,path=prior?.path??'product/vocabulary/'+id+'.yaml';assert.equal(old.has(id),Boolean(prior));changes.push({artifact:a,path,oldDigest:prior?.digest??null});}
  for(const [id,v] of Object.entries(delta.concepts))add(artifact('Term',term(id),v.designation,{profile:'sbvr-typed/v2',definition:v.definition,designations:[v.designation],sourceIdentity:sourceIdentity(id)}));
  for(const [id,v] of Object.entries(delta.factTypes))add(artifact('FactType',fact(id),v.reading,{profile:'sbvr-typed/v2',reading:v.reading,roles:Object.entries(v.roles).map(([name,id])=>({name,conceptRef:term(id)})),sourceIdentity:sourceIdentity(id)}));
  function expr(e){
    if(e.op==='fact')return {op:'fact',factRef:fact(e.fact),bindings:e.bindings};
    if(e.op==='not')return {op:e.op,operand:expr(e.operand)};
    if(e.op==='implies')return {op:e.op,antecedent:expr(e.antecedent),consequent:expr(e.consequent)};
    assert.ok(['all','any'].includes(e.op));return {op:e.op,operands:e.operands.map(expr)};
  }
  for(const r of audit){
    const prior=old.get('BR-'+r.candidateId),c=historical.candidates.find(c=>c.candidateId===r.candidateId),f=delta.formulations[r.candidateId];
    assert.ok(r.sourceFragmentIds.includes(c.sourceFragment)&&r.sourceFragmentIds.every(id=>historical.fragments.some(x=>x.id===id)));
    assert.equal(prior.artifact.spec.review.status,'pending');assert.equal(prior.artifact.spec.review.completeness,'partial');
    if(!f){assert.deepEqual(prior.artifact.spec.review.limitations,r.remainingLimitations);continue;}
    assert.ok(!(n===17&&c.sourceFragment==='art-6-caput'),'Existing ReviewRecord target cannot be retargeted');
    const a=structuredClone(prior.artifact),s=a.spec;s.review.limitations=r.remainingLimitations;s.sourceIdentity.revision=sourcePin.revision;
    s.formulation={modality:s.modality,quantifiers:f.quantifiers.map(q=>({kind:q.kind,variable:q.variable,conceptRef:term(q.concept)})),assertion:expr(f.assertion),...(f.when?{when:expr(f.when)}:{}),...(f.unless?{unless:expr(f.unless)}:{})};
    add(a,prior);
  }
  return changes.sort((a,b)=>a.path<b.path?-1:a.path>b.path?1:0);
}
export function verifyNative(n,changes,dir=join(location(n),'delta')){
  const files=d=>readdirSync(d,{withFileTypes:true}).flatMap(e=>{assert.ok(e.isFile()||e.isDirectory());return e.isFile()?[e.name]:files(join(d,e.name)).map(f=>e.name+'/'+f);});
  same(files(dir),changes.map(c=>c.path.slice(8)));
  for(const c of changes)assert.equal(readFileSync(join(dir,c.path.slice(8)),'utf8'),yaml(c.artifact),'Stale native delta');
}
function safeOutput(out){
  assert.ok(!existsSync(out),'Output directory must not exist');
  let p=resolve(out);while(!existsSync(p))p=dirname(p);
  const actual=resolve(realpathSync(p),relative(p,resolve(out))),rel=relative(realpathSync(resolve(work,'..')),actual);
  assert.ok(rel==='..'||rel.startsWith('..'+sep)||isAbsolute(rel),'Output cannot be inside protected examples');
}
function compile(n,base,out,changes,withReviews){
  safeOutput(out);mkdirSync(out,{recursive:true});cpSync(join(base,'product'),join(out,'product'),{recursive:true});
  cpSync(join(base,'intent.config.yaml'),join(out,'intent.config.yaml'));
  for(const c of changes){const path=join(out,c.path);mkdirSync(dirname(path),{recursive:true});writeFileSync(path,yaml(c.artifact),{flag:c.oldDigest?'w':'wx'});}
  const e=expected[n],before=new Map(services(base).load().artifacts.map(a=>[a.artifact.metadata.id,a])),svc=services(out),v=svc.validate(false);
  assert.equal(v.valid,true,JSON.stringify(v.model.diagnostics.filter(d=>d.severity==='error')));assert.equal(svc.validate(true).valid,false);
  const after=new Map(v.model.artifacts.map(a=>[a.artifact.metadata.id,a])),changed=new Set(changes.map(c=>c.artifact.metadata.id));
  assert.equal(after.size,before.size+e.terms+e.facts);
  for(const [id,b] of before)if(!changed.has(id))assert.equal(after.get(id)?.digest,b.digest,'Unrelated artifact changed');
  for(const c of changes){const a=after.get(c.artifact.metadata.id);assert.deepEqual(a.artifact,c.artifact);assert.notEqual(a.digest,c.oldDigest);}
  const rules=[...after.values()].filter(a=>a.artifact.kind==='BusinessRule'&&a.artifact.spec.profile==='sbvr-typed/v2');
  assert.equal(rules.length,n===16?165:35);assert.equal(rules.filter(a=>a.artifact.spec.formulation).length,n===16?162:35);
  assert.equal(rules.filter(a=>a.artifact.spec.review.completeness==='partial').length,e.reviewed);
  assert.ok(rules.every(a=>a.artifact.spec.review.status==='pending'&&a.artifact.metadata.status==='draft'));
  assert.equal([...after.values()].filter(a=>a.artifact.kind==='OpenQuestion'&&a.artifact.spec.blocking).length,e.questions);
  assert.equal([...after.values()].filter(a=>a.artifact.kind==='Evidence').length,0);
  const reviews=[...after.values()].filter(a=>a.artifact.kind==='ReviewRecord');
  assert.equal(reviews.length,withReviews?2:0);
  for(const r of reviews)for(const t of r.artifact.spec.targets)assert.equal(after.get(t.ref)?.digest,t.digest);
  assert.equal(verifyCases(n,v.model,svc.testModel(v.model)).length,e.cases);
  return {artifacts:after.size,typedRules:rules.length,typedFormulas:rules.filter(a=>a.artifact.spec.formulation).length,reviewed:e.reviewed,questions:e.questions,modelCases:e.cases,reviewRecords:reviews.length,strict:'blocked',operationalEvidence:'not-collected',
    changes:changes.map(c=>({id:c.artifact.metadata.id,path:c.path,oldDigest:c.oldDigest,newDigest:after.get(c.artifact.metadata.id).digest,sha256:hash(yaml(c.artifact))}))};
}
function evaluate(n,repo,generate=false,output=null,withReviews=false){
  const input=readInputs(n),baseBytes=readFileSync(basePath(n)),baseLock=fromJson(baseBytes);
  if(repo)verifyExternal(n,input,repo,baseLock);
  const tmp=mkdtempSync(join(tmpdir(),'prd-reg12-'));
  try{
    const p=join(tmp,'reg11');reg11Materialize(n,p,false);
    const changes=project(n,input,services(p).load(),baseLock),result=compile(n,p,join(tmp,'reg12'),changes,false);
    const manifest={schemaVersion:'regulatory-refinement-overlay/v1',resolution:n,sourcePin,sourceResolution:input.row,baseOverlaySha256:hash(baseBytes),baseProjectionSha256:baseLock.baseProjectionSha256,reviewStatus:'pending',...result};
    if(generate){
      assert.ok(repo,'Pinned external source required');
      for(const c of changes){const path=join(location(n),'delta',c.path.slice(8));mkdirSync(dirname(path),{recursive:true});
        if(existsSync(path))assert.equal(readFileSync(path,'utf8'),yaml(c.artifact));else writeFileSync(path,yaml(c.artifact),{flag:'wx'});}
      const path=join(location(n),'overlay-lock.json');if(existsSync(path))assert.equal(readFileSync(path,'utf8'),json(manifest));else writeFileSync(path,json(manifest),{flag:'wx'});
    }
    verifyNative(n,changes);assert.equal(readFileSync(join(location(n),'overlay-lock.json'),'utf8'),json(manifest),'Overlay lock stale');
    let combined=null;
    if(n===17){const b=join(tmp,'reg11-reviews');reg11Materialize(n,b,true);combined=compile(n,b,join(tmp,'reg12-reviews'),changes,true);if(output&&withReviews)compile(n,b,output,changes,true);}
    if(output&&!withReviews)compile(n,p,output,changes,false);
    return {manifest,combined};
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function check(repo,generate=false){
  return {externalSources:repo?'verified-pinned-git-blobs':'offline-pinned-delta-audit-only',resolutions:[16,17].map(n=>{
    const {manifest:m,combined}=evaluate(n,repo,generate);return {resolution:n,reviewed:m.reviewed,changes:m.changes.length,typedFormulas:m.typedFormulas,questions:m.questions,modelCases:m.modelCases,strict:m.strict,...(combined?{combinedReviewRecords:combined.reviewRecords,combinedStrict:combined.strict}:{})};
  })};
}
export function materialize(n,out,withReviews=false){
  assert.ok(expected[n]);assert.ok(!withReviews||n===17,'Reviews RC17-only');
  const r=evaluate(n,null,false,resolve(out),withReviews);return withReviews?r.combined:r.manifest;
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,a,b,c,...rest]=process.argv.slice(2);
  if(mode==='--check'&&!b)console.log(json(check(a)));
  else if(mode==='--generate'&&a&&!b)console.log(json(check(a,true)));
  else if(mode==='--materialize'&&a&&b&&(!c||c==='--with-reviews')&&!rest.length)console.log(json(materialize(Number(a),b,c==='--with-reviews')));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIR [--with-reviews]');
}
