import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,cpSync,existsSync,mkdtempSync,rmSync,realpathSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,dirname,relative,sep,isAbsolute} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {hash,root,verifyLockAnchor,verifyFiles,verifyProjection,verifyCases} from '../regulatory-v2/gates.mjs';
import {readAndVerify as readReviews} from '../regulatory-review/import-reviews.mjs';

const work=fileURLToPath(new URL('.',import.meta.url));
export const sourcePin=Object.freeze({
  repository:'DevComputaria/LexFlow',revision:'8129ac2fece8fe04e83133f8525bfbf56719f734',
  lockPath:'semantic/reg11/revision-lock.json',lockSha256:'ce7776a9ffc1d566c524cae711764260daf6c46b8355af72f8af54ff5c5bb180'
});
const expected={16:{reviewed:27,partial:24,remaining:3,terms:2,facts:19,cases:20,questions:16},17:{reviewed:1,partial:1,remaining:0,terms:2,facts:8,cases:10,questions:13}};
const json=x=>JSON.stringify(x,null,2)+'\n';
const yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0});
const fromJson=b=>JSON.parse(b.toString());
const fromYaml=b=>parse(b.toString());
const keys=x=>Object.keys(x).sort();
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const git=(repo,rev,path)=>execFileSync('git',['-C',repo,'show',rev+':'+path],{maxBuffer:16*1024*1024});
const pinned=(bytes,sha,label)=>{assert.equal(hash(bytes),sha,'Digest mismatch: '+label);return bytes;};
const snapshot=name=>readFileSync(join(work,'source',name));
const strip=row=>Object.fromEntries(Object.entries(row).filter(([k])=>!['formula','formalizationStatus','limitations'].includes(k)));
const byCandidate=rows=>new Map(rows.map(r=>[r.candidateId,r]));

export function verifyInputs(n,lockBytes,deltaBytes,auditBytes){
  assert.ok(expected[n],'Unknown resolution');
  const lock=fromJson(pinned(lockBytes,sourcePin.lockSha256,'revision lock'));
  assert.equal(lock.schemaVersion,'lexflow-formalization-revision/v1');assert.equal(lock.revision,'reg11');
  const row=lock.resolutions.find(r=>r.resolution===n),e=expected[n];assert.ok(row);
  assert.equal(row.reviewStatus,'pending');assert.equal(row.promotion,'blocked');
  const delta=fromYaml(pinned(deltaBytes,row.deltaSha256,'delta RC'+n));
  const audit=fromJson(pinned(auditBytes,row.auditSha256,'audit RC'+n));
  same(keys(delta),['concepts','factTypes','formulations']);
  assert.equal(keys(delta.concepts).length,e.terms);assert.equal(keys(delta.factTypes).length,e.facts);
  assert.equal(keys(delta.formulations).length,e.partial);
  assert.equal(audit.length,e.reviewed);assert.equal(byCandidate(audit).size,e.reviewed);
  assert.equal(audit.filter(r=>r.status==='review-required').length,e.remaining);
  same(audit.filter(r=>r.status==='partial').map(r=>r.candidateId),keys(delta.formulations));
  for(const r of audit){
    same(keys(r),['candidateId','status','reason','sourceFragmentIds']);assert.ok(r.reason.trim()&&r.sourceFragmentIds.length);
    if(r.status==='partial'){const f=delta.formulations[r.candidateId];assert.equal(f.completeness,'partial');assert.ok(f.limitations.length);}
    else assert.equal(r.status,'review-required');
  }
  return {row,delta,audit,lockBytes,deltaBytes,auditBytes};
}
export function verifyExternal(n,input,base,repo){
  const {row,delta,audit,lockBytes,deltaBytes,auditBytes}=input, rev=sourcePin.revision;
  assert.deepEqual(git(repo,rev,sourcePin.lockPath),lockBytes);
  assert.deepEqual(git(repo,rev,row.deltaPath),deltaBytes);assert.deepEqual(git(repo,rev,row.auditPath),auditBytes);
  const oldBytes=pinned(git(repo,row.baselineCommit,row.baselinePath),row.baselineSha256,'baseline catalog');
  assert.deepEqual(git(repo,rev,row.baselinePath),oldBytes,'Historical catalog rewritten');
  const old=fromYaml(oldBytes),next=fromYaml(pinned(git(repo,rev,row.catalogPath),row.catalogSha256,'new catalog'));
  assert.equal(row.baselineSha256,base.lock.sourceLock.lexflow.semanticSha256);
  assert.equal(row.baselineCommit,base.lock.sourceLock.lexflow.commit);
  assert.equal(old.source.catalogSha256,base.lock.sourceLock.lexflow.normativeSha256);
  const norm=pinned(git(repo,rev,old.source.catalogPath),old.source.catalogSha256,'normative catalog');
  assert.deepEqual(norm,git(repo,row.baselineCommit,old.source.catalogPath));
  for(const k of keys(old).filter(k=>!['vocabulary','formulations','counts'].includes(k)))assert.deepEqual(next[k],old[k],k);
  const oldRows=byCandidate(old.formulations),newRows=byCandidate(next.formulations),a=byCandidate(audit);
  same(oldRows.keys(),newRows.keys());
  same([...oldRows.values()].filter(r=>r.formula===null).map(r=>r.candidateId),a.keys());
  for(const [id,b] of oldRows){
    const c=newRows.get(id),r=a.get(id);
    if(!r)assert.deepEqual(c,b,'Existing formulation changed');
    else {
      assert.deepEqual(strip(c),strip(b),'Candidate scope changed');assert.equal(c.formalizationStatus,r.status);
      if(r.status==='partial'){assert.deepEqual(c.formula,delta.formulations[id]);assert.deepEqual(c.limitations,delta.formulations[id].limitations);}
      else {assert.equal(c.formula,null);assert.deepEqual(c.limitations,[r.reason]);}
    }
  }
  for(const [k,v] of Object.entries(old.vocabulary)){
    if(k==='typedConcepts'||k==='typedFactTypes'){
      const add=delta[k==='typedConcepts'?'concepts':'factTypes'];
      assert.ok(keys(add).every(id=>!(id in v)),'Vocabulary overwrite');
      assert.deepEqual(next.vocabulary[k],{...v,...add});
    }else assert.deepEqual(next.vocabulary[k],v);
  }
  assert.deepEqual(next.counts,row.counts);
}
function readBase(n){
  const p=root(n),bytes=readFileSync(join(p,'projection-lock.json')),lock=fromJson(bytes);
  verifyLockAnchor(n,bytes);verifyFiles(n,lock,p);
  const model=services(p).load();verifyProjection(n,lock,model);
  return {p,lock,model,lockSha256:hash(bytes)};
}
export function project(n,input,base){
  const {row,delta,audit}=input, {model,lock}=base;
  assert.equal(row.baselineSha256,lock.sourceLock.lexflow.semanticSha256);
  const old=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const oldNull=model.artifacts.filter(a=>a.artifact.kind==='BusinessRule'&&a.artifact.spec.profile==='sbvr-typed/v2'&&!a.artifact.spec.formulation);
  same(oldNull.map(a=>a.artifact.spec.sourceIdentity.identifier),audit.map(r=>r.candidateId));
  const term=id=>'TERM-RC'+n+'-'+id,fact=id=>'FACT-RC'+n+'-'+id;
  const sourceIdentity=id=>({system:'lexflow',identifier:'RC'+n+'/'+id,revision:sourcePin.revision});
  const artifact=(kind,id,title,spec)=>({apiVersion:'prd.devcomputaria/v1alpha1',kind,metadata:{id,title,status:'draft'},spec});
  const changes=[];
  function add(a,prior){
    const id=a.metadata.id,path=prior?.path??'product/vocabulary/'+id+'.yaml';
    assert.equal(old.has(id),Boolean(prior),'Unexpected existing artifact');
    changes.push({artifact:a,path,oldDigest:prior?.digest??null});
  }
  for(const [id,v] of Object.entries(delta.concepts))add(artifact('Term',term(id),v.designation,{profile:'sbvr-typed/v2',definition:v.definition,designations:[v.designation],sourceIdentity:sourceIdentity(id)}));
  for(const [id,v] of Object.entries(delta.factTypes))add(artifact('FactType',fact(id),v.reading,{profile:'sbvr-typed/v2',reading:v.reading,roles:Object.entries(v.roles).map(([name,id])=>({name,conceptRef:term(id)})),sourceIdentity:sourceIdentity(id)}));
  function expr(e){
    if(e.op==='fact')return {op:'fact',factRef:fact(e.fact),bindings:e.bindings};
    if(e.op==='not')return {op:e.op,operand:expr(e.operand)};
    if(e.op==='implies')return {op:e.op,antecedent:expr(e.antecedent),consequent:expr(e.consequent)};
    assert.ok(['all','any'].includes(e.op),'Unknown expression '+e.op);
    return {op:e.op,operands:e.operands.map(expr)};
  }
  for(const r of audit){
    const prior=old.get('BR-'+r.candidateId),a=structuredClone(prior.artifact),s=a.spec;
    const c=lock.candidates.find(c=>c.candidateId===r.candidateId);
    assert.ok(r.sourceFragmentIds.includes(c.sourceFragment)&&r.sourceFragmentIds.every(id=>lock.fragments.some(f=>f.id===id)));
    assert.equal(s.review.completeness,'review-required');assert.equal(s.review.status,'pending');assert.ok(!s.formulation);
    const f=delta.formulations[r.candidateId];s.review.completeness=r.status;
    s.review.limitations=f?f.limitations:[r.reason];s.sourceIdentity.revision=sourcePin.revision;
    if(f)s.formulation={modality:s.modality,quantifiers:f.quantifiers.map(q=>({kind:q.kind,variable:q.variable,conceptRef:term(q.concept)})),assertion:expr(f.assertion),...(f.when?{when:expr(f.when)}:{}),...(f.unless?{unless:expr(f.unless)}:{})};
    add(a,prior);
  }
  return changes.sort((a,b)=>a.path<b.path?-1:a.path>b.path?1:0);
}
const location=n=>join(work,'rc-'+n+'-2025');
function readInputs(n){return verifyInputs(n,snapshot('revision-lock.json'),snapshot('rc'+n+'-delta.yaml'),snapshot('rc'+n+'-audit.json'));}
function fileInventory(dir){
  return readdirSync(dir,{withFileTypes:true}).flatMap(e=>{
    assert.ok(e.isFile()||e.isDirectory(),'Unsupported delta file type');
    return e.isFile()?[e.name]:fileInventory(join(dir,e.name)).map(f=>e.name+'/'+f);
  });
}
export function verifyNative(n,changes,dir=join(location(n),'delta')){
  same(fileInventory(dir),changes.map(c=>c.path.slice('product/'.length)));
  for(const c of changes)assert.equal(readFileSync(join(dir,c.path.slice(8)),'utf8'),yaml(c.artifact),'Stale native delta: '+c.path);
}
function safeOutput(out){
  // Check existing ancestor's real path as well, so symlinks cannot direct writes into examples.
  assert.ok(!existsSync(out),'Output directory must not exist');
  let p=resolve(out);while(!existsSync(p))p=dirname(p);
  const actual=resolve(realpathSync(p),relative(p,resolve(out)));
  const rel=relative(realpathSync(resolve(work,'..')),actual);
  assert.ok(rel==='..'||rel.startsWith('..'+sep)||isAbsolute(rel),'Output cannot be inside protected examples');
}
function compileOverlay(n,out,base,changes,withReviews){
  safeOutput(out);mkdirSync(out,{recursive:true});
  cpSync(join(base.p,'intent.config.yaml'),join(out,'intent.config.yaml'));
  cpSync(join(base.p,'product'),join(out,'product'),{recursive:true});
  for(const c of changes){
    const path=join(out,c.path);mkdirSync(dirname(path),{recursive:true});
    writeFileSync(path,yaml(c.artifact),{flag:c.oldDigest?'w':'wx'});
  }
  const reviews=withReviews?readReviews().records:[];
  if(withReviews){assert.equal(n,17);mkdirSync(join(out,'product','reviews'));for(const a of reviews)writeFileSync(join(out,'product','reviews',a.metadata.id+'.yaml'),yaml(a),{flag:'wx'});}
  const svc=services(out),v=svc.validate(false),e=expected[n];
  assert.equal(v.valid,true,JSON.stringify(v.model.diagnostics.filter(d=>d.severity==='error')));
  assert.equal(svc.validate(true).valid,false,'Strict gate must remain blocked');
  const after=new Map(v.model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const before=new Map(base.model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const changed=new Set(changes.map(c=>c.artifact.metadata.id));
  assert.equal(after.size,before.size+e.terms+e.facts+reviews.length);
  for(const [id,b] of before)if(!changed.has(id))assert.equal(after.get(id)?.digest,b.digest,'Unrelated artifact changed: '+id);
  for(const c of changes){const id=c.artifact.metadata.id;assert.deepEqual(after.get(id)?.artifact,c.artifact);assert.notEqual(after.get(id).digest,c.oldDigest);}
  const rules=[...after.values()].filter(a=>a.artifact.kind==='BusinessRule'&&a.artifact.spec.profile==='sbvr-typed/v2');
  assert.equal(rules.length,n===16?165:35);assert.equal(rules.filter(a=>a.artifact.spec.formulation).length,n===16?162:35);
  assert.equal(rules.filter(a=>a.artifact.spec.review.completeness==='partial').length,n===16?126:33);
  assert.equal(rules.filter(a=>a.artifact.spec.review.completeness==='structured-draft').length,n===16?36:2);
  assert.ok(rules.every(a=>a.artifact.spec.review.status==='pending'&&a.artifact.metadata.status==='draft'));
  assert.equal([...after.values()].filter(a=>a.artifact.kind==='OpenQuestion'&&a.artifact.spec.blocking).length,e.questions);
  assert.equal([...after.values()].filter(a=>a.artifact.kind==='Evidence').length,0);
  assert.equal(v.model.diagnostics.filter(d=>d.code==='REVIEW_RECORD_PENDING').length,reviews.length);
  for(const r of reviews)for(const t of r.spec.targets)assert.equal(after.get(t.ref)?.digest,t.digest,'Stale historical review target');
  const cases=verifyCases(n,v.model,svc.testModel(v.model));assert.equal(cases.length,e.cases);
  return {artifacts:after.size,typedRules:rules.length,typedFormulas:rules.filter(a=>a.artifact.spec.formulation).length,questions:e.questions,modelCases:cases.length,reviewRecords:reviews.length,strict:'blocked',operationalEvidence:'not-collected',
    changes:changes.map(c=>({id:c.artifact.metadata.id,path:c.path,oldDigest:c.oldDigest,newDigest:after.get(c.artifact.metadata.id).digest,sha256:hash(yaml(c.artifact))}))};
}
function manifest(n,base,input,result){
  return {schemaVersion:'regulatory-formalization-overlay/v1',resolution:n,sourcePin,sourceResolution:input.row,baseProjectionSha256:base.lockSha256,
    sourceLock:base.lock.sourceLock,reviewStatus:'pending',...result};
}
function evaluate(n,repo,generate=false){
  const base=readBase(n),input=readInputs(n);if(repo)verifyExternal(n,input,base,repo);
  const changes=project(n,input,base),tmp=mkdtempSync(join(tmpdir(),'prd-reg11-'));
  try{
    const r=compileOverlay(n,join(tmp,'base'),base,changes,false),m=manifest(n,base,input,r);
    if(generate){
      assert.ok(repo,'Pinned external source required');
      for(const c of changes){const path=join(location(n),'delta',c.path.slice(8));mkdirSync(dirname(path),{recursive:true});
        if(existsSync(path))assert.equal(readFileSync(path,'utf8'),yaml(c.artifact));else writeFileSync(path,yaml(c.artifact),{flag:'wx'});}
      const path=join(location(n),'overlay-lock.json');if(existsSync(path))assert.equal(readFileSync(path,'utf8'),json(m));else writeFileSync(path,json(m),{flag:'wx'});
    }
    verifyNative(n,changes);assert.equal(readFileSync(join(location(n),'overlay-lock.json'),'utf8'),json(m),'Overlay lock stale');
    const combined=n===17?compileOverlay(n,join(tmp,'with-reviews'),base,changes,true):null;
    return {base,changes,manifest:m,combined};
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function check(repo,generate=false){
  return {externalSources:repo?'verified-pinned-git-blobs':'offline-pinned-delta-audit-only',resolutions:[16,17].map(n=>{
    const {manifest:m,combined}=evaluate(n,repo,generate);
    return {resolution:n,changes:m.changes.length,typedRules:m.typedRules,typedFormulas:m.typedFormulas,questions:m.questions,modelCases:m.modelCases,strict:m.strict,operationalEvidence:m.operationalEvidence,...(combined?{combinedReviewRecords:combined.reviewRecords,combinedStrict:combined.strict}:{})};
  })};
}
export function materialize(n,out,withReviews=false){
  assert.ok(expected[n]);assert.ok(!withReviews||n===17,'REG10 reviews are RC17-only');
  const {base,changes}=evaluate(n);
  return compileOverlay(n,resolve(out),base,changes,withReviews);
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,a,b,c,...rest]=process.argv.slice(2);
  if(mode==='--check'&&!b)console.log(json(check(a)));
  else if(mode==='--generate'&&a&&!b)console.log(json(check(a,true)));
  else if(mode==='--materialize'&&a&&b&&(!c||c==='--with-reviews')&&!rest.length)console.log(json(materialize(Number(a),b,c==='--with-reviews')));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIR [--with-reviews]');
}
