import assert from 'node:assert/strict';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync,cpSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {services} from '../../dist/bootstrap.js';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';
const work=fileURLToPath(new URL('.',import.meta.url)), prior=resolve(work,'../regulatory-expansion'), roadmap=resolve(work,'../regulatory-profile-roadmap');
const parentPin={merge:'5097cc9546918321bacff8d93b74a0f4f630f37e',
  roadmapLocks:{16:'4198ab18b13ffaf34148234c2075e0239716f7ee20561f1b2a6ef625c2b1d83e',17:'dd94d9db06627dac0c2bb891cbc526ddf28b7d5911c661c116c5343db5f758ee'},
  experimentalLocks:{16:'70ba5bcad842a3de4b73a687464e0998351411292e3e6d58d131a6cfa81318f4',17:'88331f38a667d3a6cc385f11ab8192cbb672a83d777d90c56126c3b500840fa7'}};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0}),load=p=>JSON.parse(readFileSync(p,'utf8'));
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const save=(p,bytes,gen)=>{if(gen&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),bytes,'Stale generated artifact '+p);};
function priorModels(n){
  const rd=join(roadmap,'rc-'+n+'-2025'),rl=readFileSync(join(rd,'projection-lock.json')),rp=readFileSync(join(rd,'report.json'));
  assert.equal(hash(rl),parentPin.roadmapLocks[n]);assert.equal(hash(rp),JSON.parse(rl).reportSha256);
  const dir=join(prior,'rc-'+n+'-2025'),lockBytes=readFileSync(join(dir,'projection-lock.json'));
  assert.equal(hash(lockBytes),parentPin.experimentalLocks[n]);const lock=JSON.parse(lockBytes);
  assert.equal(hash(readFileSync(join(dir,'report.json'))),lock.reportSha256);
  const models=new Map();
  for(const [file,digest] of Object.entries(lock.artifacts)){
    const bytes=readFileSync(join(dir,file));assert.equal(hash(bytes),digest);
    const a=parse(bytes.toString());assert.equal(a.spec.strictGate,'blocked');
    models.set(a.spec.sourceCandidate,{artifact:a,digest,file});
  }
  return {models,records:new Map(JSON.parse(rp).records.map(x=>[x.candidateId,x]))};
}
function adaptExpr(n,e){
  switch(e.op){
    case 'fact':return {op:'fact',factRef:'FACT-RC'+n+'-'+e.fact,bindings:e.bindings};
    case 'not':return {op:'not',operand:adaptExpr(n,e.operand)};
    case 'all':case 'any':return {op:e.op,operands:e.operands.map(x=>adaptExpr(n,x))};
    case 'implies':return {op:'implies',antecedent:adaptExpr(n,e.antecedent),consequent:adaptExpr(n,e.consequent)};
    case 'forall':case 'exists':return {op:e.op,variable:e.variable,conceptRef:'TERM-RC'+n+'-'+e.concept,body:adaptExpr(n,e.body)};
    default:throw new Error('Unsupported NATIVE-01 expression '+e.op);
  }
}
export function buildCandidates(n,baseModel,ctx,names){
  const {models,records}=priorModels(n),selected=load(join(work,'rc'+n+'-selection.json')),index=names.indexes.get(n),byId=new Map(baseModel.artifacts.map(x=>[x.artifact.metadata.id,x]));
  assert.equal(selected.length,2);assert.equal(new Set(selected.map(x=>x.candidateId)).size,2);
  return selected.map(row=>{
    assert.equal(row.phase,'reg17');assert.ok(row.rationale.length>50);
    const {artifact:a,digest,file}=models.get(row.candidateId),rec=records.get(row.candidateId),spec=a.spec,m=spec.model;
    assert.equal(rec.disposition,'experiment-existing-slice');assert.deepEqual(rec.target,{...spec.target,kind:'BusinessRule'});
    assert.equal(Object.keys(m.eventTypes).length,0);assert.ok(!m.exclusiveFacts?.length,'NATIVE-01 excludes unsupported exclusivity');
    const target=byId.get(spec.target.ref),ts=target.artifact.spec,si=ts.sourceIdentity;
    assert.equal(target.digest,spec.target.digest);assert.equal(si.identifier,row.candidateId);
    assert.equal(si.sourceLocator,spec.sourceLocator);assert.equal(si.sourceTextSha256,spec.sourceTextSha256);
    assert.deepEqual(ts.review.limitations,spec.originalLimitations);assert.deepEqual(ts.review.questionRefs,spec.questionRefs);
    assert.equal(ts.modality,spec.modality);
    if(ctx.source){const r=ctx.source.get(row.candidateId);assert.equal(r.formalizationStatus,'partial');assert.equal(r.sourceFragment,si.sourceLocator.split('#')[1]);assert.deepEqual(r.limitations,ts.review.limitations);}
    const alias=index.byId.get(row.candidateId);assert.equal(alias.canonicalName,spec.canonicalCandidate);
    same(Object.keys(row.branchSources),m.branches.map(b=>b.id));
    const name=canonical(index.act,alias.fragmentRefs,'regra',m.title,'prd-reg19-native-formalization',row.candidateId,names.g);
    const native={apiVersion:'prd.devcomputaria/v1alpha1',kind:'RuleFormalization',metadata:{id:'RFORM-'+name,title:m.title,status:'draft'},spec:{
      profile:'sbvr-typed/v3',target:spec.target,sourceIdentity:{candidateId:row.candidateId,sourceRevision:si.revision,sourceLocator:si.sourceLocator,sourceTextSha256:si.sourceTextSha256,canonicalCandidate:alias.canonicalName},
      branches:m.branches.map(b=>{
        assert.equal(row.branchSources[b.id],si.sourceLocator.split('#')[1]);
        return {id:b.id,sourceFragmentRef:row.branchSources[b.id],modality:ts.modality,bind:b.bind.map(x=>({variable:x.variable,conceptRef:'TERM-RC'+n+'-'+x.concept})),
          ...(b.when?{when:adaptExpr(n,b.when)}:{}),...(b.unless?{unless:adaptExpr(n,b.unless)}:{}),assertion:adaptExpr(n,b.assertion)};
      }),
      review:{status:'pending'},claim:'candidate-factual-observation-only',strictGate:'blocked',
      limitations:[...new Set([...ts.review.limitations,...m.limitations,'NATIVE-01: only candidate representation and static validation; no native factual evaluation or compliance.'])],questionRefs:ts.review.questionRefs}};
    return {file:'formalizations/'+name+'.yaml',artifact:native,experimental:{file,digest,cases:spec.cases.length},rationale:row.rationale};
  });
}
function inspectCombined(svc,base,outputs){
  const sourceFiles=outputs.map(o=>({path:'product/'+o.file,text:yaml(o.artifact)})),combined=svc.compile([...svc.workspace.productFiles(),...sourceFiles]);
  assert.equal(combined.diagnostics.filter(d=>d.severity==='error').length,0,JSON.stringify(combined.diagnostics.filter(d=>d.severity==='error')));
  assert.equal(combined.diagnostics.filter(d=>d.code==='RFORM_PENDING'&&d.severity==='unsupported').length,outputs.length);
  const oldById=new Map(base.artifacts.map(x=>[x.artifact.metadata.id,x.digest])),newById=new Map(combined.artifacts.map(x=>[x.artifact.metadata.id,x]));
  assert.equal(combined.artifacts.length,base.artifacts.length+outputs.length);
  for(const [id,digest] of oldById)assert.equal(newById.get(id)?.digest,digest,'Historical digest changed: '+id);
  const review=combined.artifacts.filter(x=>x.artifact.kind==='ReviewRecord');
  for(const rr of review)for(const t of rr.artifact.spec.targets)assert.equal(newById.get(t.ref).digest,t.digest);
  const oldTests=svc.testModel(base),newTests=svc.testModel(combined);assert.deepEqual(newTests,oldTests);
  assert.equal(combined.artifacts.filter(x=>x.artifact.kind==='RuleFormalization').length,outputs.length);
  return {combined,modelCases:newTests.tests.length,reviewRecords:review.length,legacyArtifacts:base.artifacts.length,added:outputs.length,strictGate:'blocked'};
}
export function check(repo,gen=false){
  assert.ok(!gen||repo,'External pinned LexFlow source required');
  const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg19-'));
  try{return {sourceVerification:repo?'external-pinned-git':'offline-native-snapshot',resolutions:[16,17].map(n=>{
    const folder=join(work,'rc-'+n+'-2025'),basePath=join(tmp,'base-'+n);reg14(n,basePath);const svc=services(basePath),v=svc.validate(false);
    assert.equal(v.valid,true);assert.equal(svc.validate(true).valid,false);
    const ctx=verifySource(n,repo),outputs=buildCandidates(n,v.model,ctx,names),result=inspectCombined(svc,v.model,outputs);
    const files=Object.fromEntries(outputs.map(o=>[o.file,yaml(o.artifact)]));
    for(const [path,bytes] of Object.entries(files))save(join(folder,path),bytes,gen);
    same(readdirSync(join(folder,'formalizations')),Object.keys(files).map(p=>p.slice('formalizations/'.length)));
    const report={schemaVersion:'regulatory-native-01-report/v1',sourcePin,parentPin,resolution:n,stage:'NATIVE-01',nativeEvaluation:'not-implemented',reviewStatus:'pending',operationalEvidence:'not-collected',
      added:result.added,legacyArtifacts:result.legacyArtifacts,reviewRecords:result.reviewRecords,modelCases:result.modelCases,strictGate:result.strictGate,
      formalizations:outputs.map(o=>({id:o.artifact.metadata.id,file:o.file,target:o.artifact.spec.target,experimental:o.experimental,rationale:o.rationale}))};
    save(join(folder,'report.json'),json(report),gen);
    const lock={schemaVersion:'regulatory-native-01-lock/v1',sourcePin,parentPin,resolution:n,selectionSha256:hash(readFileSync(join(work,'rc'+n+'-selection.json'))),
      reportSha256:hash(json(report)),artifacts:Object.fromEntries(Object.entries(files).map(([p,b])=>[p,hash(b)]))};
    save(join(folder,'projection-lock.json'),json(lock),gen);
    const {formalizations,...summary}=report;return summary;
  })};}finally{rmSync(tmp,{recursive:true,force:true});}
}
export function materialize(n,out){
  assert.ok([16,17].includes(n));assert.ok(!existsSync(out),'Output path must not exist');
  check();reg14(n,out);const folder=join(work,'rc-'+n+'-2025'),lock=load(join(folder,'projection-lock.json'));
  for(const [file,digest] of Object.entries(lock.artifacts)){
    const bytes=readFileSync(join(folder,file));assert.equal(hash(bytes),digest);
    const p=join(out,'product',file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});
  }
  const svc=services(out);assert.equal(svc.validate(false).valid,true);assert.equal(svc.validate(true).valid,false);return {resolution:n,formalizations:Object.keys(lock.artifacts).length,strictGate:'blocked'};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));
  else if(mode==='--generate'&&arg)console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out)console.log(json(materialize(Number(arg),resolve(out))));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIRECTORY');
}
