import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync,readdirSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,dirname,basename,relative,isAbsolute,sep} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg24} from '../regulatory-native-technical/project.mjs';
import {services} from '../../dist/bootstrap.js';

const work=fileURLToPath(new URL('.',import.meta.url)),baseDir=resolve(work,'../regulatory-native-technical');
const sourceDir=join(work,'source');
export const sourcePin=Object.freeze({
  repository:'DevComputaria/LexFlow',
  revision:'b07a418c5c5f8ffb51af1a83e8e43865a9a73975',
  exportPath:'preview-ui/public/provenance/reg25-regulatory-reviews.json',
  exportSha256:'1294ac7ca7b62878026d92d09f01bea7990df00adc941059432b386a7521a360',
  graphPath:'preview-ui/public/provenance/reg25-regulatory-reviews.jsonld',
  graphSha256:'9f0f08144531d9ff21d572b2610fd9091d5d24e2c72fcd6cec68090e1b0fc9de',
  pinsPath:'reviews/reg25/pins.json',
  pinsSha256:'0aa15b3c13b4ef1b82c94f18e253103f85489d0ba1a515779dc8136a2e919944',
  prdRevision:'c6ddf8f3bccb2f9b1356e92d379c1a7baf55f47b',
  catalogRevision:'cd6fd163d7c26f2849d5a3e0afc352e3cdce02a6',
  projectionHashes:{16:'5bb4de4e5534d24007548bc9a617fca49201bbf53cf3f8b7cf024c6bed92d92e',17:'9e5597b9f2e665d0283bc87ab3f29afd55d30afe2bcfc2680ba1ed61b708f0cd'}
});
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0});
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const readJson=raw=>JSON.parse(raw.toString('utf8'));
const pin=(raw,digest,label)=>{assert.equal(hash(raw),digest,label+' digest mismatch');return readJson(raw);};
const read=(file,digest)=>{const b=readFileSync(file);assert.equal(hash(b),digest,'Digest mismatch: '+file);return b;};
const local=(p)=>join(sourceDir,basename(p));
const git=(repo,ref,p)=>execFileSync('git',['-C',repo,'show',ref+':'+p],{maxBuffer:16*1024*1024});
const ref=(a)=>({ref:a.artifact.metadata.id,kind:a.artifact.kind,digest:a.digest});
const state={competence:'not-verified',legalApproval:'not-granted',operationalEvidence:'not-collected',strictGate:'blocked'};
const keys=(x,expected)=>same(Object.keys(x),expected);
const uri=(id)=>({'@id':id});
const graphId=(r)=>'urn:lexflow:regulatory-review:'+r.id;

export function verifyExport(raw,graphRaw,pinsRaw){
  const payload=pin(raw,sourcePin.exportSha256,'Export'),graph=pin(graphRaw,sourcePin.graphSha256,'PROV-O'),manifest=pin(pinsRaw,sourcePin.pinsSha256,'Manifest');
  assert.equal(payload.schemaVersion,'lexflow-regulatory-review-records/v1');
  assert.equal(manifest.schemaVersion,'lexflow-regulatory-review-pins/v1');
  for(const x of [payload,manifest]){assert.equal(x.sourceRevision,sourcePin.catalogRevision);assert.equal(x.prdRevision,sourcePin.prdRevision);}
  assert.equal(payload.pinsSha256,sourcePin.pinsSha256);assert.equal(payload.reviewStatus,'pending-independent-validation');assert.equal(payload.strictGate,'blocked');
  assert.deepEqual(payload.records.map(r=>r.resolution),[16,17]);assert.deepEqual(manifest.resolutions.map(r=>r.resolution),[16,17]);
  const nodes=new Map(graph['@graph'].map(x=>[x['@id'],x]));assert.equal(nodes.size,graph['@graph'].length);
  for(const r of payload.records){
    const n=r.resolution,p=manifest.resolutions.find(q=>q.resolution===n),f=r.form,s=r.source;
    const expectedIds=Array.from({length:n===16?16:13},(_,i)=>'Q-RC'+n+'-A'+String(i+1).padStart(2,'0')).filter(id=>!['Q-RC17-A03','Q-RC17-A04'].includes(id));
    same(p.questions.map(q=>q.id),expectedIds);same(f.answers.map(q=>q.questionId),expectedIds);
    assert.equal(p.projectionSha256,sourcePin.projectionHashes[n]);
    assert.equal(f.schemaVersion,'lexflow-regulatory-review-response/v1');assert.equal(f.resolution,n);
    assert.equal(f.sourceRevision,sourcePin.catalogRevision);assert.equal(f.prdRevision,sourcePin.prdRevision);assert.equal(f.projectionSha256,p.projectionSha256);
    assert.equal(r.reviewKind,'technical-recommendation');assert.equal(r.submissionMode,'assistant-mediated-user-authorized');
    for(const [k,v] of Object.entries(state))assert.equal(r[k],v);
    assert.equal(f.reviewRole,'engenharia');assert.equal(f.authorityVerificationRef,null);assert.equal(f.submissionMode,'assistida');assert.equal(f.recommendation,'encaminhar-para-revisao-independente');
    assert.equal(s.repository,sourcePin.repository);assert.equal(s.commentId,p.commentId);assert.equal(s.issue,p.issue);assert.equal(s.bodySha256,p.bodySha256);
    assert.equal(s.receiptSha256,p.receiptSha256);assert.equal(s.receiptPath,p.receiptPath);assert.equal(r.id,'github-comment-'+s.commentId+'-sha256-'+s.bodySha256);
    for(const a of f.answers){
      const q=p.questions.find(q=>q.id===a.questionId);assert.equal(a.questionDigest,q.digest);assert.equal(a.disposition,'recomendar');assert.ok(['A','B'].includes(a.selectedAlternative));
      assert.equal(a.interpretation,q.alternatives[a.selectedAlternative==='A'?0:1]);assert.deepEqual(a.sourceReferences,q.fragments);assert.deepEqual(a.affectedArtifacts,q.directRules);assert.deepEqual(a.evidenceReferences,[]);
      const node=nodes.get(graphId(r)+':answer:'+a.questionId);assert.equal(node?.['@type'],'prov:Entity');
      assert.deepEqual(node['prov:wasDerivedFrom'],uri(graphId(r)));
      const qnode=nodes.get(node['lex:reviewsQuestion']['@id']);assert.equal(qnode?.['lex:digest'],a.questionDigest);assert.equal(qnode?.['lex:questionId'],a.questionId);
      assert.equal(node['lex:alternative'],a.selectedAlternative);assert.equal(node['lex:disposition'],a.disposition);
    }
    const comment=nodes.get('urn:github:issuecomment:'+s.commentId+':sha256:'+s.bodySha256);
    assert.equal(comment?.['@type'],'prov:Entity');assert.deepEqual(comment['prov:atLocation'],uri(s.url));
    assert.deepEqual(comment['prov:wasAttributedTo'],uri('urn:github:account:'+s.account.id));
    assert.equal(nodes.get(comment['prov:wasGeneratedBy']['@id'])?.['@type'],'prov:Activity');
    const receipt=nodes.get('urn:sha256:'+s.receiptSha256);assert.deepEqual(receipt?.['prov:wasDerivedFrom'],uri(comment['@id']));
    const response=nodes.get(graphId(r));assert.deepEqual(response?.['prov:wasDerivedFrom'],uri(receipt['@id']));assert.equal(response['lex:legalApproval'],'not-granted');
  }
  return {payload,manifest,graph};
}

export function verifyReceipt(r,bytes){
  const s=r.source,c=pin(bytes,s.receiptSha256,'Receipt');
  keys(c,['schemaVersion','repository','issue','commentId','url','author','createdAt','updatedAt','body','bodySha256']);
  assert.equal(c.schemaVersion,'lexflow-github-comment-receipt/v1');
  for(const k of ['repository','issue','commentId','url','createdAt','updatedAt','bodySha256'])assert.equal(c[k],s[k]);
  assert.equal(c.url,`https://github.com/${c.repository}/issues/${c.issue}#issuecomment-${c.commentId}`);
  assert.equal(c.createdAt,c.updatedAt,'Edited comment requires reviewed revision');assert.deepEqual(c.author,s.account);
  assert.equal(hash(c.body),c.bodySha256);assert.equal(basename(s.receiptPath),c.commentId+'-'+c.bodySha256+'.json');
  const blocks=[...c.body.matchAll(/```yaml\r?\n([\s\S]*?)\r?\n```/g)];assert.equal(blocks.length,1);
  assert.deepEqual(parse(blocks[0][1],{uniqueKeys:true,maxAliasCount:0}),r.form,'Receipt form differs from export');
  return c;
}

export function loadSources(lexflow){
  const paths=[sourcePin.exportPath,sourcePin.graphPath,sourcePin.pinsPath];
  const bytes=paths.map(p=>readFileSync(local(p)));
  const v=verifyExport(...bytes);
  same(readdirSync(join(sourceDir,'receipts')),v.payload.records.map(r=>basename(r.source.receiptPath)));
  for(const r of v.payload.records){
    const bytes=readFileSync(join(sourceDir,'receipts',basename(r.source.receiptPath)));
    verifyReceipt(r,bytes);
    if(lexflow)assert.deepEqual(git(lexflow,sourcePin.revision,r.source.receiptPath),bytes);
  }
  if(lexflow){
    paths.forEach((p,i)=>assert.deepEqual(git(lexflow,sourcePin.revision,p),bytes[i]));
    for(const p of v.manifest.resolutions)assert.equal(hash(git(lexflow,sourcePin.catalogRevision,p.catalogPath)),p.catalogSha256,'LexFlow catalog pin');
  }
  return v;
}

/** Derive affected targets conservatively from explicit question references and exact
 * fragment equality, never from lexical similarity or a presumed legal conclusion. */
export function impactFor(question,answer,model){
  const byId=new Map(model.artifacts.map(x=>[x.artifact.metadata.id,x]));
  const q=byId.get(answer.questionId);assert.equal(q?.artifact.kind,'OpenQuestion');
  assert.equal(q.digest,answer.questionDigest,'Stale canonical OpenQuestion digest');assert.equal(q.digest,question.digest);
  assert.equal(q.artifact.spec.blocking,true);assert.equal(q.artifact.spec.question,question.question);assert.deepEqual(q.artifact.spec.suggestions,question.alternatives);
  const rules=model.artifacts.filter(x=>x.artifact.kind==='BusinessRule');
  const direct=rules.filter(a=>a.artifact.spec.review?.questionRefs?.includes(answer.questionId));
  same(direct.map(a=>a.artifact.metadata.id),answer.affectedArtifacts);
  const fragments=rules.filter(a=>question.fragments.includes(a.artifact.spec.sourceIdentity?.sourceLocator));
  const ruleIds=new Set([...direct,...fragments].map(a=>a.artifact.metadata.id));
  const reqs=model.artifacts.filter(a=>a.artifact.kind==='Requirement'&&(
    a.artifact.spec.externalRefs?.some(e=>e.system==='bacen-navigator'&&question.fragments.includes(e.identifier)) ||
    a.artifact.links?.some(l=>l.relation==='governed-by'&&ruleIds.has(l.target))));
  return {question:ref(q),directRules:direct.map(ref),fragmentRules:fragments.map(ref),requirements:reqs.map(ref),
    ruleImpactStatus:direct.length?'explicit-reference':fragments.length?'exact-fragment-candidate':'no-native-rule-found-review-required',
    requirementImpactStatus:reqs.length?'candidate-references':'no-native-requirement-found-review-required',
    scope:'candidate-impact-not-material-approval'};
}

export function project(r,pin,model){
  const f=r.form,s=r.source,n=r.resolution;
  const impacts=f.answers.map(a=>impactFor(pin.questions.find(q=>q.id===a.questionId),a,model));
  const targets=new Map();
  for(const i of impacts)for(const t of [i.question,...i.directRules,...i.fragmentRules,...i.requirements])targets.set(t.ref,t);
  const record={apiVersion:'prd.devcomputaria/v1alpha1',kind:'ReviewRecord',metadata:{id:'REV-RC'+n+'-'+s.commentId+'-'+s.bodySha256,title:'RC'+n+' — propostas técnicas para revisão independente',status:'draft'},spec:{
    profile:'review-record/v1',reviewKind:r.reviewKind,
    source:{repository:sourcePin.repository,revision:sourcePin.revision,recordId:r.id,exportPath:sourcePin.exportPath,exportSha256:sourcePin.exportSha256,graphPath:sourcePin.graphPath,graphSha256:sourcePin.graphSha256,commentRepository:s.repository,issue:s.issue,commentId:s.commentId,commentUrl:s.url,account:s.account,createdAt:s.createdAt,updatedAt:s.updatedAt,bodySha256:s.bodySha256,receiptSha256:s.receiptSha256,receiptPath:s.receiptPath},
    sourceRevision:f.prdRevision,projectionSha256:f.projectionSha256,submissionMode:r.submissionMode,
    reviewRole:f.reviewRole,reviewAuthority:f.reviewAuthority,conflictOfInterest:f.conflictOfInterest,
    // v1 uses the non-promoting 'requer-revisao' code. Original precise
    // recommendation, full form and per-question digests remain archived.
    recommendation:'requer-revisao',reviewNotes:f.reviewNotes+' Recomendação original: '+f.recommendation+'.',
    ...state,targets:[...targets.values()].sort((a,b)=>a.ref.localeCompare(b.ref,'en')),
    answers:f.answers.map(a=>({id:a.questionId,questionRef:a.questionId,disposition:a.disposition,alternative:a.selectedAlternative,interpretation:a.interpretation,rationale:a.rationale,conditions:a.conditionsAndExceptions,references:a.sourceReferences,evidenceRequirements:a.evidenceRequirements,openPoints:a.openPoints}))
  }};
  return {record,impacts};
}

function save(file,content,generate){
  if(generate&&!existsSync(file)){mkdirSync(dirname(file),{recursive:true});writeFileSync(file,content,{flag:'wx'});}
  else assert.equal(readFileSync(file,'utf8'),content,'Stale immutable artifact: '+file);
}
function safeOutput(out){
  for(const p of [work,resolve(work,'..')]){
    const rel=relative(p,out);assert.ok(rel==='..'||rel.startsWith('..'+sep)||isAbsolute(rel),'Output must be outside examples; preserve historical source.');
  }
  assert.ok(!existsSync(out),'Output directory must not exist');
}

export function materialize(n,out,v=loadSources(),generate=false){
  assert.ok([16,17].includes(n));out=resolve(out);safeOutput(out);
  const lock=join(baseDir,'rc-'+n+'-2025','projection-lock.json');
  read(lock,sourcePin.projectionHashes[n]);
  const {model,service}=reg24(n,out);
  const r=v.payload.records.find(r=>r.resolution===n),p=v.manifest.resolutions.find(p=>p.resolution===n);
  const {record,impacts}=project(r,p,model);
  const folder=join(work,'rc-'+n+'-2025'),name=record.metadata.id+'.yaml',bytes=yaml(record);
  save(join(folder,'review-records',name),bytes,generate);
  same(readdirSync(join(folder,'review-records')),[name]);
  const output=join(out,'product','reviews',name);mkdirSync(dirname(output),{recursive:true});writeFileSync(output,bytes,{flag:'wx'});
  const svc=services(out),vld=svc.validate(false),after=vld.model;assert.equal(vld.valid,true,JSON.stringify(after.diagnostics.filter(d=>d.severity==='error')));
  assert.equal(svc.validate(true).valid,false,'Strict must remain blocked');
  assert.equal(after.artifacts.length,model.artifacts.length+1);
  const before=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a.digest]));
  for(const a of after.artifacts)if(a.artifact.metadata.id!==record.metadata.id)assert.equal(a.digest,before.get(a.artifact.metadata.id),'Historical artifact changed');
  assert.equal(after.diagnostics.filter(d=>d.code==='REVIEW_RECORD_PENDING').length,model.diagnostics.filter(d=>d.code==='REVIEW_RECORD_PENDING').length+1);
  assert.equal(after.artifacts.filter(a=>a.artifact.kind==='Evidence').length,model.artifacts.filter(a=>a.artifact.kind==='Evidence').length);
  assert.deepEqual(svc.testModel(after),service.testModel(model),'Historical decision cases changed');
  assert.ok(after.artifacts.filter(a=>a.artifact.kind==='OpenQuestion').every(a=>a.artifact.spec.blocking===true));
  const report={schemaVersion:'regulatory-review-proposals-report/v1',resolution:n,sourcePin,record:{id:record.metadata.id,sha256:hash(bytes)},originalRecommendation:r.form.recommendation,normalizedRecommendation:record.spec.recommendation,
    ...state,preservedArtifacts:model.artifacts.length,reviewRecords:after.artifacts.filter(a=>a.artifact.kind==='ReviewRecord').length,questions:record.spec.answers.length,
    targets:record.spec.targets.length,impactByQuestion:impacts,historicalDecisionCases:svc.testModel(after).tests.length};
  save(join(folder,'report.json'),json(report),generate);
  return {record,report,model:after,service:svc};
}

export function check(lexflow,generate=false){
  const v=loadSources(lexflow),d=mkdtempSync(join(tmpdir(),'reg25-prd-'));
  try{return [16,17].map(n=>{const {report}=materialize(n,join(d,'rc'+n),v,generate);const {impactByQuestion,...summary}=report;return summary;});}
  finally{rmSync(d,{recursive:true,force:true});}
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));
  else if(mode==='--generate')console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out)console.log(json(materialize(Number(arg),out).report));
  else throw Error('Usage: --check [PINNED_LEXFLOW] | --generate [PINNED_LEXFLOW] | --materialize 16|17 NEW_DIRECTORY');
}
