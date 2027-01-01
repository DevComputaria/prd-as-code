import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync,readdirSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {stringify} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg23,reexecutePrevious as reg23Previous} from '../regulatory-native-pilot-completion/project.mjs';
import {services} from '../../dist/bootstrap.js';
import {observeCandidate,describeObservation} from '../../dist/domain/sbvr-native-observation.js';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url)),prior=resolve(work,'../regulatory-native-pilot-completion'),roadmap=resolve(work,'../regulatory-profile-roadmap');
const pins={merge:'55928edf8a59817bf6faa03085f927ea7ee1b9d5',
  reg23Locks:{16:'2eafdbb8218af7a241a78448b00317a4efa6cc6b351486e2dcdb7a7817f7eeba',17:'8cd541500371b5394ed214869eca563e3832449f255eacd4e07235dd63ad1c48'},
  reg18ReviewSha256:'b5ee437f1711e365a4933f0cac7ddb7b74eda4d7d3bdaf8cd858ef335740706a',
  reg18LockSha256:'4198ab18b13ffaf34148234c2075e0239716f7ee20561f1b2a6ef625c2b1d83e'};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0}),load=p=>JSON.parse(readFileSync(p,'utf8'));
const save=(p,bytes,gen)=>{if(gen&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),bytes,'Stale '+p);};
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const fId=x=>'FACT-RC16-'+x,tId=x=>'TERM-RC16-'+x;
function priorReport(n){
  const d=join(prior,'rc-'+n+'-2025'),b=readFileSync(join(d,'projection-lock.json'));assert.equal(hash(b),pins.reg23Locks[n]);
  const l=JSON.parse(b),rb=readFileSync(join(d,'report.json'));assert.equal(hash(rb),l.reportSha256);
  for(const [p,digest] of Object.entries({...l.artifacts,...l.snapshots}))assert.equal(hash(readFileSync(join(d,p))),digest);
  return JSON.parse(rb);
}
export function taskSelection(){
  const bytes=readFileSync(join(roadmap,'rc16-pending-review.json'));assert.equal(hash(bytes),pins.reg18ReviewSha256);
  const lock=readFileSync(join(roadmap,'rc-16-2025','projection-lock.json'));assert.equal(hash(lock),pins.reg18LockSha256);
  const rb=readFileSync(join(roadmap,'rc-16-2025','report.json'));assert.equal(hash(rb),JSON.parse(lock).reportSha256);
  const selected=JSON.parse(bytes).filter(x=>x.disposition==='technical-slice');assert.equal(selected.length,23);
  const r=JSON.parse(rb).records.filter(x=>x.disposition==='technical-slice');
  same(r.map(x=>x.candidateId),selected.map(x=>x.candidateId));
  for(const row of selected){const x=r.find(y=>y.candidateId===row.candidateId);assert.deepEqual([row.rationale,row.action,row.acceptanceTest],[x.rationale,x.action,x.acceptanceTest]);}
  return new Map(r.map(x=>[x.candidateId,x]));
}
export function validateSelection(grouped,task){
  const models=grouped.flatMap(x=>x.models),blocked=grouped.flatMap(x=>x.blocked),reviews=grouped.flatMap(x=>x.review);
  same([...models,...blocked].map(x=>x.candidateId),task.keys());same(reviews.map(x=>x.candidateId),models.map(x=>x.candidateId));
  assert.equal(new Set([...models,...blocked].map(x=>x.candidateId)).size,23);
  assert.equal(new Set(reviews.map(x=>x.candidateId)).size,reviews.length);
  assert.ok(blocked.every(b=>typeof b.reason==='string'&&b.reason.length>30));
  assert.ok(reviews.every(b=>typeof b.improvement==='string'&&b.improvement.length>20));
  return {models,blocked,reviews};
}
function convert(e){
  switch(e.op){case 'fact':return {op:e.op,factRef:fId(e.fact),bindings:e.bindings};
    case 'not':return {op:e.op,operand:convert(e.operand)};
    case 'all':case 'any':return {op:e.op,operands:e.operands.map(convert)};
    case 'implies':return {op:e.op,antecedent:convert(e.antecedent),consequent:convert(e.consequent)};
    case 'forall':case 'exists':return {op:e.op,variable:e.variable,conceptRef:tId(e.concept),body:convert(e.body)};
    default:throw Error('Unsupported technical expression '+e.op);}
}
function facts(e,out=new Set()){
  if(Array.isArray(e))e.forEach(x=>facts(x,out));else if(e&&typeof e==='object'){if(e.op==='fact'&&typeof e.fact==='string')out.add(e.fact);Object.values(e).forEach(x=>facts(x,out));}
  return out;
}
export function build(model,ctx,names,selection,task){
  const byId=new Map(model.artifacts.map(x=>[x.artifact.metadata.id,x])),idx=names.indexes.get(16),existing=new Set(model.artifacts.filter(x=>x.artifact.kind==='RuleFormalization').map(a=>a.artifact.spec.sourceIdentity.candidateId));
  return selection.models.map(m=>{
    const id=m.candidateId,row=task.get(id),br=byId.get(row.target.ref),ts=br.artifact.spec,si=ts.sourceIdentity,alias=idx.byId.get(id);
    assert.ok(!existing.has(id));assert.equal(br.digest,row.target.digest);assert.equal(si.identifier,id);assert.equal(si.sourceLocator,row.source.sourceLocator);assert.equal(si.sourceTextSha256,row.source.sourceTextSha256);assert.equal(alias.canonicalName,row.canonicalCandidate);
    assert.deepEqual(ts.review.limitations,row.originalLimitations);same(ts.review.questionRefs,row.questionRefs.map(q=>q.ref));
    assert.equal(ts.review.completeness,'partial');assert.equal(ts.review.status,'pending');
    assert.ok(ts.review.limitations.every(l=>m.limitations.includes(l)));assert.equal(Object.keys(m.eventTypes).length,0);assert.ok(!m.exclusiveFacts?.length);
    if(ctx.source){const s=ctx.source.get(id);assert.equal(s.modality,ts.modality);assert.equal(s.formalizationStatus,'partial');assert.deepEqual(s.limitations,ts.review.limitations);assert.equal(s.sourceFragment,si.sourceLocator.split('#')[1]);same(Object.keys(m.predicates),facts(s.formula));}
    for(const [f,sig] of Object.entries(m.predicates)){
      const record=byId.get(fId(f));assert.equal(record.artifact.kind,'FactType');
      assert.deepEqual(Object.fromEntries(record.artifact.spec.roles.map(r=>[r.name,r.conceptRef])),Object.fromEntries(Object.entries(sig).map(([k,v])=>[k,tId(v)])));
    }
    const name=canonical(idx.act,alias.fragmentRefs,'regra',m.title,'prd-reg24-native-technical',id,names.g);
    return {file:'formalizations/'+name+'.yaml',sourceModel:m,technicalReview:selection.reviews.find(x=>x.candidateId===id),task:row,
      artifact:{apiVersion:'prd.devcomputaria/v1alpha1',kind:'RuleFormalization',metadata:{id:'RFORM-'+name,title:m.title,status:'draft'},spec:{
        profile:'sbvr-typed/v3',target:row.target.kind?{ref:row.target.ref,digest:row.target.digest}:row.target,
        sourceIdentity:{candidateId:id,sourceRevision:si.revision,sourceLocator:si.sourceLocator,sourceTextSha256:si.sourceTextSha256,canonicalCandidate:alias.canonicalName},
        branches:m.branches.map(b=>({id:b.id,sourceFragmentRef:si.sourceLocator.split('#')[1],modality:ts.modality,bind:b.bind.map(q=>({variable:q.variable,conceptRef:tId(q.concept)})),
          ...(b.when?{when:convert(b.when)}:{}),...(b.unless?{unless:convert(b.unless)}:{}),assertion:convert(b.assertion)})),
        review:{status:'pending'},claim:'candidate-factual-observation-only',strictGate:'blocked',
        limitations:[...new Set([...ts.review.limitations,...m.limitations,'REG24: technical factual recorte only; underlying review, scope, evidence and legal limitations remain.'])],questionRefs:ts.review.questionRefs}}};
  });
}
function testNew(model,o,names){
  const id=o.artifact.metadata.id,desc=describeObservation(model,id),m=o.sourceModel,candidate=m.candidateId;
  assert.deepEqual(desc.types,m.types.map(tId).sort());assert.deepEqual(desc.predicates,Object.fromEntries(Object.entries(m.predicates).map(([f,s])=>[fId(f),Object.fromEntries(Object.entries(s).map(([r,t])=>[r,tId(t)]))])));
  assert.ok(m.cases.length>=3&&m.cases.length<=5);assert.equal(new Set(m.cases.map(c=>c.id)).size,m.cases.length);
  const truth=new Set();
  const cases=m.cases.map(c=>{
    assert.ok(!c.expectedError);assert.deepEqual(c.events,[]);
    const input={schemaVersion:desc.schemaVersion,formalization:desc.formalization,datasetKind:'synthetic',
      snapshot:{domains:Object.fromEntries(Object.entries(c.domains).map(([k,v])=>[tId(k),v])),facts:c.facts.map(f=>({...f,fact:fId(f.fact)})),events:[]}};
    const r=observeCandidate(model,id,input);assert.deepEqual(r.observations,c.expected,candidate+'/'+c.id);assert.deepEqual(r.incompleteBranches,c.expectedIncompleteBranches);
    assert.equal(r.strictGate,'blocked');assert.equal(r.operationalEvidence,'not-collected');
    r.observations.forEach(x=>truth.add(x.assertion));
    return {id:c.id,input,expected:{observations:c.expected,incompleteBranches:c.expectedIncompleteBranches},observed:{observations:r.observations,incompleteBranches:r.incompleteBranches,snapshotDigest:r.snapshotDigest}};
  });
  assert.ok(['T','F','U'].every(v=>truth.has(v)),'T/F/U coverage missing: '+candidate);
  const idx=names.indexes.get(16),alias=idx.byId.get(candidate),ex=cases[0],examplePath='snapshots/'+canonical(idx.act,alias.fragmentRefs,'cenario','snapshot sintetico '+candidate+' '+ex.id,'prd-reg24-technical-snapshot',candidate+':'+ex.id,names.g)+'.json';
  return {candidateId:candidate,formalization:desc.formalization,businessRule:desc.businessRule,technicalReview:o.technicalReview,reg18Action:o.task.action,reg18AcceptanceTest:o.task.acceptanceTest,examplePath,cases};
}
export function residualCoverage(n,model,matrix,newCandidates){
  const base=load(join(roadmap,'rc-'+n+'-2025','report.json')),decisions=new Map(base.records.map(r=>[r.candidateId,r.disposition]));
  const nativeByCandidate=new Map(model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization').map(a=>[a.artifact.spec.sourceIdentity.candidateId,a]));
  const caseCount=new Map();
  const add=(id,cases)=>{assert.ok(!caseCount.has(id),'Duplicate candidate case inventory: '+id);caseCount.set(id,cases);};
  const r21=load(resolve(work,'../regulatory-native-observation','rc-'+n+'-2025','report.json')),r22=load(resolve(work,'../regulatory-native-extensions','rc-'+n+'-2025','report.json')),r23=priorReport(n);
  for(const c of r21.candidates)add(c.candidateId,c.cases.length);
  const extension=[...nativeByCandidate.values()].find(a=>a.artifact.metadata.id===r22.formalization.ref);
  assert.ok(extension);add(extension.artifact.spec.sourceIdentity.candidateId,r22.cases.length);
  for(const c of [...r23.candidates,...newCandidates])add(c.candidateId,c.cases.length);
  same(caseCount.keys(),nativeByCandidate.keys());
  const byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const rows=[...matrix.values()].map(r=>{
    const f=nativeByCandidate.get(r.candidateId),profile=r.categoryActions.some(a=>a.workstream==='profile-engineering'),d=decisions.get(r.candidateId),target=byId.get(r.target.ref);
    assert.equal(target?.digest,r.target.digest);assert.equal(target?.artifact.spec.review.completeness,'partial');
    assert.equal(Boolean(d),profile);
    if(f)assert.deepEqual(f.artifact.spec.target,{ref:r.target.ref,digest:r.target.digest});
    return {candidateId:r.candidateId,canonicalCandidate:r.canonicalCandidate,target:r.target,source:r.source,
      nativeRecorte:f?{ref:f.artifact.metadata.id,digest:f.digest,syntheticCases:caseCount.get(r.candidateId)}:null,
      profileEngineering:profile,reg18Disposition:d??'outside-profile-engineering',categoryActions:r.categoryActions,questionRefs:r.questionRefs,
      remainingLimitations:r.remainingLimitations,nativeStatus:'partial',reviewStatus:'pending',strictGate:'blocked',operationalEvidence:'not-collected'};
  });
  assert.equal(rows.length,n===16?126:33);
  assert.equal(rows.filter(r=>r.nativeRecorte).length,nativeByCandidate.size);
  return {schemaVersion:'regulatory-native-residual-coverage/v1',resolution:n,totalPartial:rows.length,withNativeSlice:rows.filter(r=>r.nativeRecorte).length,
    withoutNativeSlice:rows.filter(r=>!r.nativeRecorte).length,profileTotal:rows.filter(r=>r.profileEngineering).length,
    profileWithNativeSlice:rows.filter(r=>r.profileEngineering&&r.nativeRecorte).length,profileWithoutNativeSlice:rows.filter(r=>r.profileEngineering&&!r.nativeRecorte).length,
    syntheticCases:rows.reduce((s,r)=>s+(r.nativeRecorte?.syntheticCases??0),0),strictGate:'blocked',rows};
}
function reexecutePrior(n,model){
  const report=priorReport(n),old=reg23Previous(n,model);let observation=old.observations,count=old.total;
  for(const c of report.candidates)for(const v of c.cases){
    const r=observeCandidate(model,v.input.formalization.ref,v.input);
    assert.deepEqual(r.observations,v.expected.observations);assert.deepEqual(r.incompleteBranches,v.expected.incompleteBranches);
    assert.equal(r.strictGate,'blocked');count++;observation+=r.observations.length;
  }
  assert.equal(count,report.totalCasesNative);assert.equal(observation,report.observations);
  return {cases:count,observations:observation,expectedRejections:old.expectedRejected};
}
export function check(repo,gen=false){
  assert.ok(!gen||repo,'External pinned source required');const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg24-'));
  try{
    const task=taskSelection(),grouped=[load(join(work,'rc16-a.json')),load(join(work,'rc16-b.json'))],selection=validateSelection(grouped,task);
    const summaries=[16,17].map(n=>{
      const {service,model}=reg23(n,join(tmp,'base-'+n)),ctx=verifySource(n,repo),folder=join(work,'rc-'+n+'-2025');
      const outputs=n===16?build(model,ctx,names,selection,task):[];
      const combined=service.compile([...service.workspace.productFiles(),...outputs.map(o=>({path:'product/'+o.file,text:yaml(o.artifact)}))]);
      assert.ok(!combined.diagnostics.some(d=>d.severity==='error'),JSON.stringify(combined.diagnostics.filter(d=>d.severity==='error')));
      assert.equal(combined.artifacts.length,model.artifacts.length+outputs.length);
      for(const a of model.artifacts)assert.equal(combined.artifacts.find(x=>x.artifact.metadata.id===a.artifact.metadata.id).digest,a.digest);
      const rr=combined.artifacts.filter(a=>a.artifact.kind==='ReviewRecord');for(const r of rr)for(const t of r.artifact.spec.targets)assert.equal(combined.artifacts.find(x=>x.artifact.metadata.id===t.ref).digest,t.digest);
      assert.deepEqual(service.testModel(combined),service.testModel(model));assert.throws(()=>service.assertValid(combined,true));
      const prior=reexecutePrior(n,combined),candidates=outputs.map(o=>testNew(combined,o,names)),addedCases=candidates.reduce((a,c)=>a+c.cases.length,0),addedObservations=candidates.reduce((s,c)=>s+c.cases.reduce((t,x)=>t+x.observed.observations.length,0),0);
      const files=Object.fromEntries(outputs.map(o=>[o.file,yaml(o.artifact)]));
      for(const [p,b] of Object.entries(files))save(join(folder,p),b,gen);
      if(outputs.length)same(readdirSync(join(folder,'formalizations')),Object.keys(files).map(p=>p.slice(15)));
      for(const c of candidates)save(join(folder,c.examplePath),json(c.cases[0].input),gen);
      const coverage=residualCoverage(n,combined,ctx.matrix,candidates);
      assert.equal(coverage.syntheticCases,prior.cases+addedCases);
      save(join(folder,'residual-coverage.json'),json(coverage),gen);
      const {rows:coverageRows,...coverageSummary}=coverage;
      const report={schemaVersion:'regulatory-native-technical-report/v1',sourcePin,pins,resolution:n,strictGate:'blocked',reviewStatus:'pending',operationalEvidence:'not-collected',
        preservedArtifacts:model.artifacts.length,reviewRecords:rr.length,historicalDecisionCases:service.testModel(model).tests.length,
        priorRform:model.artifacts.filter(x=>x.artifact.kind==='RuleFormalization').length,addedRform:outputs.length,
        totalRform:combined.artifacts.filter(x=>x.artifact.kind==='RuleFormalization').length,
        reviewedTechnical:n===16?task.size:0,blockedTechnical:n===16?selection.blocked.map(b=>({...b,source:task.get(b.candidateId).source})):[],
        priorNativeCases:prior.cases,newNativeCases:addedCases,totalNativeCases:prior.cases+addedCases,
        observations:prior.observations+addedObservations,expectedRejections:prior.expectedRejections,residualCoverage:coverageSummary,candidates};
      save(join(folder,'report.json'),json(report),gen);
      const lock={schemaVersion:'regulatory-native-technical-lock/v1',sourcePin,pins,resolution:n,groupSha256:{a:hash(readFileSync(join(work,'rc16-a.json'))),b:hash(readFileSync(join(work,'rc16-b.json')))},reportSha256:hash(json(report)),residualCoverageSha256:hash(json(coverage)),
        artifacts:Object.fromEntries(Object.entries(files).map(([p,b])=>[p,hash(b)])),snapshots:Object.fromEntries(candidates.map(c=>[c.examplePath,hash(json(c.cases[0].input))]))};
      save(join(folder,'projection-lock.json'),json(lock),gen);
      const {candidates:_discard,...summary}=report;return summary;
    });
    return {sourceVerification:repo?'external-pinned-catalog':'offline-pinned-projection',resolutions:summaries};
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function materialize(n,out){
  assert.ok([16,17].includes(n)&&!existsSync(out));reg23(n,out);
  const folder=join(work,'rc-'+n+'-2025'),lock=load(join(folder,'projection-lock.json'));
  for(const [file,digest] of Object.entries(lock.artifacts)){const bytes=readFileSync(join(folder,file));assert.equal(hash(bytes),digest);const p=join(out,'product',file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});}
  const service=services(out);assert.equal(service.validate(false).valid,true);assert.equal(service.validate(true).valid,false);return {service,model:service.load()};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));else if(mode==='--generate'&&arg)console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out){const {model}=materialize(Number(arg),resolve(out));console.log(json({resolution:Number(arg),formalizations:model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization').length,strictGate:'blocked'}));}
  else throw Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIRECTORY');
}
