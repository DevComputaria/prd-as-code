import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {join,dirname,resolve} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {tmpdir} from 'node:os';
import {services} from '../../dist/bootstrap.js';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {hash} from '../regulatory-v2/gates.mjs';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url)),prior=resolve(work,'../regulatory-expansion');
const parentPin={merge:'fcfdbec4861360b01f904d1acc1e29d32d067f4c',locks:{16:'70ba5bcad842a3de4b73a687464e0998351411292e3e6d58d131a6cfa81318f4',17:'88331f38a667d3a6cc385f11ab8192cbb672a83d777d90c56126c3b500840fa7'}};
const json=x=>JSON.stringify(x,null,2)+'\n',load=p=>JSON.parse(readFileSync(p,'utf8'));
const equalKeys=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const nonempty=x=>typeof x==='string'&&x.trim().length>=12;
export const dispositions=['technical-slice','profile-extension-required','external-or-human-blocked','structural-only-slice'];
function save(p,bytes,generate){if(generate&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),bytes,'Stale '+p);}
function parentRows(n){
  const dir=join(prior,'rc-'+n+'-2025'),lockBytes=readFileSync(join(dir,'projection-lock.json')),reportBytes=readFileSync(join(dir,'report.json'));
  assert.equal(hash(lockBytes),parentPin.locks[n]);const lock=JSON.parse(lockBytes);
  assert.equal(hash(reportBytes),lock.reportSha256);
  assert.equal(hash(readFileSync(join(prior,'rc'+n+'-selection.json'))),lock.selectionSha256);
  assert.equal(hash(readFileSync(join(prior,'rc'+n+'-pilots.json'))),lock.pilotsSha256);
  const report=JSON.parse(reportBytes);assert.equal(report.strictGate,'blocked');assert.equal(report.resolution,n);
  return report.coverage.rows;
}
export function qualifyRows(rows,matrix,reviews){
  const pending=rows.filter(r=>r.disposition==='not-selected-this-batch'),reviewMap=new Map();
  for(const r of reviews){
    equalKeys(Object.keys(r),['candidateId','disposition','rationale','action','acceptanceTest']);
    assert.ok(dispositions.includes(r.disposition)&&nonempty(r.rationale)&&nonempty(r.action)&&nonempty(r.acceptanceTest),'Incomplete review: '+r.candidateId);
    assert.ok(!reviewMap.has(r.candidateId),'Duplicate review: '+r.candidateId);
    reviewMap.set(r.candidateId,r);
  }
  equalKeys(reviewMap.keys(),pending.map(x=>x.candidateId));
  const eligible=[...matrix.values()].filter(x=>x.categoryActions.some(a=>a.workstream==='profile-engineering'));
  equalKeys(rows.map(r=>r.candidateId),eligible.map(x=>x.candidateId));
  assert.equal(new Set(rows.map(r=>r.candidateId)).size,rows.length);
  return rows.map(r=>{
    const m=matrix.get(r.candidateId),q=reviewMap.get(r.candidateId);
    assert.deepEqual(r.target,m.target);assert.equal(r.canonicalCandidate,m.canonicalCandidate);
    assert.deepEqual(r.originalLimitations,m.remainingLimitations);assert.deepEqual(r.questionRefs,m.questionRefs);
    assert.equal(m.strictGate,'blocked');assert.equal(m.reviewStatus,'pending');
    const outcome=q?q.disposition:r.disposition==='deferred-after-selection-review'?'deferred-existing-reason':'experiment-existing-slice';
    return {candidateId:r.candidateId,canonicalCandidate:r.canonicalCandidate,target:r.target,source:m.source,
      originalLimitations:m.remainingLimitations,questionRefs:m.questionRefs,categoryActions:m.categoryActions,
      previousDisposition:r.disposition,disposition:outcome,
      ...(q?{rationale:q.rationale,action:q.action,acceptanceTest:q.acceptanceTest}:r.reason?{rationale:r.reason}:{improvement:r.improvement??'Modelo experimental REG16 já registrado; ver lock anterior.'}),
      nativeStatus:'partial',reviewStatus:'pending',strictGate:'blocked',operationalEvidence:'not-collected'};
  });
}
export function validateContract(contract){
  assert.equal(contract.status,'proposed-not-implemented');assert.equal(contract.futureProfile,'sbvr-typed/v3');assert.equal(contract.strictGate,'blocked');
  const e=contract.candidateEnvelope;
  assert.equal(e.proposedKind,'RuleFormalization');assert.equal(e.metadataStatus,'draft');assert.equal(e.reviewStatus,'pending');
  assert.equal(e.activation,'never-automatic');assert.equal(e.target.refKind,'BusinessRule');assert.equal(e.target.digestAlgorithm,'sha256');
  assert.equal(e.reviewDigestPolicy,'new-digest-needs-new-review');
  equalKeys(e.branchFields,['id','sourceFragmentRef','modality','bind','when','unless','assertion']);
  assert.ok(Object.values(contract.evaluationSemantics).every(nonempty));
  const priorStages=new Set();
  for(const s of contract.stages){
    assert.ok(!priorStages.has(s.id)&&nonempty(s.title)&&nonempty(s.change));
    assert.ok(s.requires.every(x=>priorStages.has(x)),'Stage dependency cycle or absent');
    assert.ok(s.entryPoints.length>0&&s.entryPoints.every(p=>!p.includes('..')&&existsSync(resolve(work,'../..',p))),'Unknown entry point');
    assert.ok(s.acceptance.length>=3&&s.acceptance.every(nonempty));
    priorStages.add(s.id);
  }
  equalKeys(priorStages,['NATIVE-01','NATIVE-02','NATIVE-03','NATIVE-04','NATIVE-05']);
}
function factRefs(e,key){
  const out=new Set();
  function walk(v){if(!v||typeof v!=='object')return;if(v.op==='fact'&&typeof v[key]==='string')out.add(v[key]);for(const child of Object.values(v))walk(child);}
  walk(e);return [...out].sort();
}
export function verifyNativeTrace(n,records,model,source){
  const byId=new Map(model.artifacts.map(x=>[x.artifact.metadata.id,x])),facts=[...byId.keys()].filter(x=>x.startsWith('FACT-RC'+n+'-'));
  return records.map(r=>{
    const target=byId.get(r.target.ref);assert.equal(target?.digest,r.target.digest);assert.equal(target?.artifact.kind,'BusinessRule');
    const spec=target.artifact.spec;assert.equal(spec.review.completeness,'partial');assert.equal(spec.review.status,'pending');
    assert.deepEqual(spec.review.limitations,r.originalLimitations);equalKeys(spec.review.questionRefs,r.questionRefs.map(q=>q.ref));
    for(const q of r.questionRefs){assert.equal(byId.get(q.ref)?.artifact.kind,'OpenQuestion');assert.equal(byId.get(q.ref)?.digest,q.digest);}
    assert.equal(spec.sourceIdentity.sourceLocator,r.source.sourceLocator);assert.equal(spec.sourceIdentity.sourceTextSha256,r.source.sourceTextSha256);
    const refs=factRefs(spec.formulation,'factRef');assert.ok(refs.length>0);
    assert.ok(refs.every(id=>byId.get(id)?.artifact.kind==='FactType'));
    if(source){
      const original=source.get(r.candidateId);
      assert.equal(original.formalizationStatus,'partial');assert.deepEqual(original.limitations,spec.review.limitations);
      equalKeys(refs,factRefs(original.formula,'fact').map(f=>'FACT-RC'+n+'-'+f));
    }
    const mention=[...(r.rationale+' '+r.action+' '+r.acceptanceTest).matchAll(/\bF-[A-Z0-9]+(?:-[A-Z0-9]+)*(?:-\*)?/g)].map(x=>'FACT-RC'+n+'-'+x[0]);
    for(const id of mention){assert.ok(id.endsWith('*')?facts.some(f=>f.startsWith(id.slice(0,-1))):facts.includes(id),'Unknown reviewed FactType: '+id);}
    return {...r,nativePredicateRefs:refs};
  });
}
export function check(repo,generate=false){
  assert.ok(!generate||repo,'External pinned LexFlow source required');
  const contractBytes=readFileSync(join(work,'native-contract.json')),contract=JSON.parse(contractBytes);validateContract(contract);
  const planBytes=readFileSync(join(work,'rc17-native-migration-plan.md'));assert.ok(planBytes.length>500);
  const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg18-'));
  try{return {sourceVerification:repo?'external-pinned-git':'offline-native-snapshot',resolutions:[16,17].map(n=>{
    const ctx=verifySource(n,repo),rows=parentRows(n),reviewBytes=n===16?readFileSync(join(work,'rc16-pending-review.json')):Buffer.from('[]'),reviews=JSON.parse(reviewBytes);
    const base=join(tmp,'reg14-'+n);reg14(n,base);const svc=services(base),native=svc.validate(false);assert.equal(native.valid,true);assert.equal(svc.validate(true).valid,false);
    const qualified=verifyNativeTrace(n,qualifyRows(rows,ctx.matrix,reviews),native.model,ctx.source),idx=names.indexes.get(n);
    assert.equal(qualified.length,n===16?84:10);assert.equal(reviews.length,n===16?71:0);
    const records=qualified.map(r=>{
      const alias=idx.byId.get(r.candidateId);
      assert.equal(alias.canonicalName,r.canonicalCandidate);
      return {recordName:canonical(idx.act,alias.fragmentRefs,'auditoria','qualificacao de lacuna do perfil nativo','prd-reg18-profile-roadmap',r.candidateId,names.g),...r};
    });
    assert.equal(new Set(records.map(r=>r.recordName)).size,records.length);
    const counts=Object.fromEntries([...dispositions,'deferred-existing-reason','experiment-existing-slice'].map(d=>[d,records.filter(r=>r.disposition===d).length]));
    assert.equal(Object.values(counts).reduce((s,c)=>s+c,0),records.length);
    const report={schemaVersion:'regulatory-profile-roadmap-report/v1',sourcePin,parentPin,resolution:n,nativeContractStatus:contract.status,
      totalEligible:records.length,newCandidateReviews:reviews.length,counts,nativePartial:ctx.matrix.size,strictGate:'blocked',reviewStatus:'pending',operationalEvidence:'not-collected',records};
    const folder=join(work,'rc-'+n+'-2025');save(join(folder,'report.json'),json(report),generate);
    const lock={schemaVersion:'regulatory-profile-roadmap-lock/v1',sourcePin,parentPin,resolution:n,inputReviewSha256:hash(reviewBytes),nativeContractSha256:hash(contractBytes),rc17PlanSha256:hash(planBytes),reportSha256:hash(json(report))};
    save(join(folder,'projection-lock.json'),json(lock),generate);
    return {resolution:n,totalEligible:records.length,newCandidateReviews:reviews.length,counts,nativePartial:ctx.matrix.size,strictGate:'blocked'};
  })};}finally{rmSync(tmp,{recursive:true,force:true});}
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,repo]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(repo)));
  else if(mode==='--generate'&&repo)console.log(json(check(repo,true)));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW');
}
