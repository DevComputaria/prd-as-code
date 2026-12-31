import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,cpSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,relative,sep,isAbsolute} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {hash,root,verifyLockAnchor,verifyFiles,verifyProjection} from '../regulatory-v2/gates.mjs';

const work=fileURLToPath(new URL('./rc17-art6/',import.meta.url));
export const sourcePin=Object.freeze({
  repository:'DevComputaria/LexFlow',revision:'bd8e1705b36ccbce3bf8df4175c307e0b27b0a4d',
  exportPath:'preview-ui/public/provenance/rc17-art6-reviews.json',
  exportSha256:'d83c6b7be7034229d93670cc7832ef2c4af9677811ccbe5506648ee011d136e2',
  graphPath:'preview-ui/public/provenance/rc17-art6-reviews.jsonld',
  graphSha256:'68a3aec245391d44eaca26f80c31d1178adaed746a56dd1df6666dada3118add',
  prdRevision:'7dd8865aee9092fd1c079938bb73460cb080291b',
  projectionSha256:'8891be88f7b51a4e08f151c87dc1c18c167892a17a3b5d4b58c4992accb0a7d8'
});
const comments=[8262365187,8262589564];
const legalOutcomes=['condicional','inconclusivo','condicional','inconclusivo','condicional','condicional'];
const sourcePath=join(work,'source','lexflow-reviews.json');
const recordsPath=join(work,'review-records');
const git=(repo,file)=>execFileSync('git',['-C',repo,'show',sourcePin.revision+':'+file],{maxBuffer:16*1024*1024});
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const parseJson=b=>JSON.parse(b.toString('utf8'));

export function verifyExport(bytes){
  assert.equal(hash(bytes),sourcePin.exportSha256,'LexFlow pinned export digest mismatch');
  const payload=parseJson(bytes);
  assert.equal(payload.schemaVersion,'lexflow-review-records/v1');
  assert.equal(payload.resolution,17);
  assert.equal(payload.sourceLocator,'2025/normativos_52767#art-6-caput');
  assert.equal(payload.sourceRevision,sourcePin.prdRevision);assert.equal(payload.projectionSha256,sourcePin.projectionSha256);
  assert.equal(payload.reviewStatus,'pending-independent-legal-validation');assert.equal(payload.strictGate,'blocked');assert.equal(payload.operationalEvidence,'not-collected');
  assert.deepEqual(payload.records.map(r=>r.source.commentId),comments);
  for(const r of payload.records){
    assert.equal(r.sourceRevision,sourcePin.prdRevision);assert.equal(r.projectionSha256,sourcePin.projectionSha256);
    assert.equal(r.form.sourceRevision,r.sourceRevision);assert.equal(r.form.projectionSha256,r.projectionSha256);assert.equal(r.form.issue,r.source.issue);
    assert.equal(r.competence,'not-verified');assert.equal(r.legalApproval,'not-granted');assert.equal(r.strictGate,'blocked');assert.equal(r.operationalEvidence,'not-collected');
    assert.equal(r.submissionMode,'assistant-mediated-user-authorized');
  }
  assert.equal(payload.records[0].reviewKind,'technical-recommendation');
  assert.equal(payload.records[1].reviewKind,'legal-draft-pending');
  assert.deepEqual(payload.records[0].form.questions.map(q=>[q.id,q.alternative]),[['Q-RC17-A03','A'],['Q-RC17-A04','A']]);
  assert.deepEqual(payload.records[1].form.answers.map(q=>q.conclusion),legalOutcomes);
  return payload;
}
/** Read Git objects at reviewed commit, not a mutable checkout or Pages URL. */
export function verifyExternal(lexflow,bytes,payload){
  assert.deepEqual(git(lexflow,sourcePin.exportPath),bytes,'External export differs from archived read-only input');
  const graphBytes=git(lexflow,sourcePin.graphPath);
  assert.equal(hash(graphBytes),sourcePin.graphSha256,'External PROV-O graph digest mismatch');
  const graph=parseJson(graphBytes)['@graph'];
  for(const r of payload.records){
    const receipt=git(lexflow,r.source.receiptPath);assert.equal(hash(receipt),r.source.receiptSha256);
    const c=parseJson(receipt);assert.equal(c.commentId,r.source.commentId);assert.equal(c.issue,r.source.issue);
    assert.deepEqual(c.author,r.source.account);assert.equal(hash(c.body),r.source.bodySha256);
    assert.equal(c.createdAt,r.source.createdAt);assert.equal(c.updatedAt,r.source.updatedAt);assert.equal(c.url,r.source.url);
    const blocks=[...c.body.matchAll(/```yaml\r?\n([\s\S]*?)\r?\n```/g)];
    assert.equal(blocks.length,1);assert.deepEqual(parse(blocks[0][1]),r.form);
    const node=graph.find(x=>x['@id']===`urn:github:issuecomment:${c.commentId}:sha256:${c.bodySha256}`);
    assert.ok(node,'Missing PROV comment');assert.equal(node['prov:atLocation']['@id'],c.url);
    assert.equal(node['prov:wasAttributedTo']['@id'],'urn:github:account:'+c.author.id);
    assert.ok(graph.some(x=>x['@id']===node['prov:wasGeneratedBy']['@id']&&x['@type']==='prov:Activity'));
  }
}
export function baseProduct(){
  const p=root(17),lockBytes=readFileSync(join(p,'projection-lock.json')),lock=parseJson(lockBytes);
  verifyLockAnchor(17,lockBytes);verifyFiles(17,lock,p);
  const model=services(p).load();verifyProjection(17,lock,model);
  return {p,lock,model};
}
function formAnswer(q,technical){
  return technical?{id:q.id,questionRef:q.id,disposition:q.disposition,alternative:q.alternative,interpretation:q.interpretation,rationale:q.rationale,
    conditions:[q.exceptions],references:q.sourceReferences,evidenceRequirements:[],openPoints:q.openPoints}:
    {id:q.questionId,questionRef:'Q-RC17-'+q.questionId.split('.')[0],disposition:q.conclusion,rationale:q.rationale,conditions:q.conditions,references:q.references,evidenceRequirements:q.evidenceRequirements,openPoints:q.openPoints};
}
export function project(payload,base){
  const {model,lock}=base;
  const targetIds=[
    ...lock.ambiguities.filter(x=>x.fragmentRefs.includes('art-6-caput')).map(x=>x.prdId),
    ...lock.candidates.filter(x=>x.sourceFragment==='art-6-caput').map(x=>x.id),
    ...lock.requirements.filter(x=>x.sourceFragments.includes('art-6-caput')).map(x=>x.id),
  ];
  assert.equal(targetIds.length,8);
  const targets=targetIds.map(id=>{
    const a=model.artifacts.find(a=>a.artifact.metadata.id===id);
    assert.ok(a,'Missing review target '+id);
    return {ref:id,kind:a.artifact.kind,digest:a.digest};
  });
  return payload.records.map(r=>{
    const technical=r.reviewKind==='technical-recommendation',f=r.form,s=r.source;
    const id='REV-RC17-'+s.commentId+'-'+s.bodySha256;
    return {apiVersion:'prd.devcomputaria/v1alpha1',kind:'ReviewRecord',metadata:{id,title:technical?'RC17 art. 6 — recomendação técnica A/A':'RC17 art. 6 — minuta jurídica pendente',status:'draft'},spec:{
      profile:'review-record/v1',reviewKind:r.reviewKind,
      source:{repository:sourcePin.repository,revision:sourcePin.revision,recordId:r.id,exportPath:sourcePin.exportPath,exportSha256:sourcePin.exportSha256,graphPath:sourcePin.graphPath,graphSha256:sourcePin.graphSha256,
        commentRepository:s.repository,issue:s.issue,commentId:s.commentId,commentUrl:s.url,account:s.account,createdAt:s.createdAt,updatedAt:s.updatedAt,bodySha256:s.bodySha256,receiptSha256:s.receiptSha256,receiptPath:s.receiptPath},
      sourceRevision:r.sourceRevision,projectionSha256:r.projectionSha256,submissionMode:r.submissionMode,
      reviewRole:f.reviewRole,reviewAuthority:f.reviewAuthority??f.reviewScope,conflictOfInterest:f.conflictOfInterest,recommendation:f.recommendation,reviewNotes:f.reviewNotes,
      competence:r.competence,legalApproval:r.legalApproval,operationalEvidence:r.operationalEvidence,strictGate:r.strictGate,
      targets:structuredClone(targets),answers:(technical?f.questions:f.answers).map(q=>formAnswer(q,technical))
    }};
  });
}
function serialize(a){return stringify(a,{aliasDuplicateObjects:false,lineWidth:0});}
export function readAndVerify(lexflow){
  const bytes=readFileSync(sourcePath),payload=verifyExport(bytes),base=baseProduct();
  if(lexflow)verifyExternal(lexflow,bytes,payload);
  const records=project(payload,base);
  same(readdirSync(recordsPath),records.map(a=>a.metadata.id+'.yaml'));
  for(const a of records)assert.equal(readFileSync(join(recordsPath,a.metadata.id+'.yaml'),'utf8'),serialize(a),'Stale ReviewRecord projection');
  return {records,base,externalVerified:Boolean(lexflow)};
}
/** Materialize a fresh workspace, never edit the historical product. */
export function materialize(out,records,base){
  for(const protectedRoot of [base.p,work]){
    const rel=relative(resolve(protectedRoot),resolve(out));
    assert.ok(rel==='..'||rel.startsWith('..'+sep)||isAbsolute(rel),'Output cannot be inside historical or source projection.');
  }
  assert.ok(!existsSync(out),'Output directory must not exist; preserve prior revisions.');
  mkdirSync(out,{recursive:true});
  cpSync(join(base.p,'product'),join(out,'product'),{recursive:true});
  cpSync(join(base.p,'intent.config.yaml'),join(out,'intent.config.yaml'));
  const folder=join(out,'product','reviews');mkdirSync(folder);
  for(const a of records)writeFileSync(join(folder,a.metadata.id+'.yaml'),serialize(a));
  const svc=services(out),v=svc.validate(false);
  assert.equal(v.valid,true,JSON.stringify(v.model.diagnostics.filter(d=>d.severity==='error')));
  assert.equal(svc.validate(true).valid,false,'Strict review must remain blocked');
  assert.equal(v.model.artifacts.length,base.model.artifacts.length+records.length);
  assert.equal(v.model.diagnostics.filter(d=>d.code==='REVIEW_RECORD_PENDING').length,records.length);
  assert.ok(v.model.artifacts.every(a=>a.artifact.kind!=='Evidence'));
  const historical=new Map(base.model.artifacts.map(a=>[a.artifact.metadata.id,a.digest]));
  for(const a of v.model.artifacts.filter(a=>a.artifact.kind!=='ReviewRecord'))assert.equal(a.digest,historical.get(a.artifact.metadata.id),'Historical artifact changed');
  const tests=svc.testModel(v.model);
  assert.equal(tests.passed,true);assert.equal(tests.tests.length,10);assert.deepEqual(tests.unboundScenarios,[]);
  return {schemaVersion:'regulatory-review-overlay-report/v1',sourceRevision:sourcePin.revision,sourceExportSha256:sourcePin.exportSha256,graphSha256:sourcePin.graphSha256,baseProjectionSha256:sourcePin.projectionSha256,
    artifacts:v.model.artifacts.length,reviewRecords:records.length,reviewTargets:records.map(r=>({id:r.metadata.id,targets:r.spec.targets.length,answers:r.spec.answers.length})),modelCases:tests.tests.length,strict:'blocked',legalApproval:'not-granted',operationalEvidence:'not-collected'};
}
export function check(lexflow){
  const {records,base,externalVerified}=readAndVerify(lexflow);
  const tmp=mkdtempSync(join(tmpdir(),'prd-review-'));
  try{return {...materialize(join(tmp,'product'),records,base),externalSources:externalVerified?'verified-pinned-git-blobs':'offline-pinned-export-only'};}
  finally{rmSync(tmp,{recursive:true,force:true});}
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg]=process.argv.slice(2);
  if(mode==='--generate'){
    assert.ok(arg,'Pinned LexFlow checkout required');
    const bytes=git(arg,sourcePin.exportPath),payload=verifyExport(bytes),base=baseProduct();
    verifyExternal(arg,bytes,payload);
    // Existing snapshot cannot be overwritten by a different revision.
    if(existsSync(sourcePath))assert.deepEqual(readFileSync(sourcePath),bytes);
    else writeFileSync(sourcePath,bytes,{flag:'wx'});
    const records=project(payload,base);
    for(const a of records){
      const file=join(recordsPath,a.metadata.id+'.yaml'),content=serialize(a);
      if(existsSync(file))assert.equal(readFileSync(file,'utf8'),content,'ReviewRecord is immutable');
      else writeFileSync(file,content,{flag:'wx'});
    }
    console.log(JSON.stringify(check(arg),null,2));
  }else if(mode==='--materialize'){
    assert.ok(arg,'Output directory required');const {records,base}=readAndVerify();console.log(JSON.stringify(materialize(resolve(arg),records,base),null,2));
  }else if(mode==='--check')console.log(JSON.stringify(check(arg),null,2));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize NEW_DIR');
}
