import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync,readdirSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg22} from '../regulatory-native-extensions/project.mjs';
import {services} from '../../dist/bootstrap.js';
import {observeCandidate,describeObservation} from '../../dist/domain/sbvr-native-observation.js';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';
const work=fileURLToPath(new URL('.',import.meta.url)),ext=resolve(work,'../regulatory-native-extensions'),obs=resolve(work,'../regulatory-native-observation');
const pins={merge:'c152949d5e76ba852d9007fb3aa6fd25ef65149f',
  reg16Locks:{16:'4f39f2d1b6867bac1a482d4136e1507c5ec46ad5bdcca66b91a23bbc2d6500bc',17:'8f43896bb1c938c2069fc807539c3b96af7911dde84fa42d1a3ae15b0fdf0eba'},
  reg17Locks:{16:'70ba5bcad842a3de4b73a687464e0998351411292e3e6d58d131a6cfa81318f4',17:'88331f38a667d3a6cc385f11ab8192cbb672a83d777d90c56126c3b500840fa7'},
  reg21Locks:{16:'b6643d7eb306326ee4a4a9fc69e6a4fdbb92547ae268b0be53b073f88e44a013',17:'b430f8b9c4977badf883a6c13b9986ea75cdd82b4f4597f1a19444e9d12b6935'},
  reg22Locks:{16:'ac261c72378706f767518efcf03afebb60902d4839291d18ea55ed2b443f0e99',17:'1431056a7fadcc9db2f05c2a1aa0c4323f85e3af5b26bc87064193544602a868'}};
const expected={16:['RC16-art-4-par-1-base','RC16-art-6-inc-II-base','RC16-art-6-inc-V-base','RC16-art-10-par-3-base','RC16-art-20-caput-base'],17:['RC17-art-3-caput-base','RC17-art-5-caput-base','RC17-art-9-par-1-base','RC17-art-9-par-2-inc-I-base']};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0}),load=p=>JSON.parse(readFileSync(p,'utf8'));
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const fId=(n,x)=>'FACT-RC'+n+'-'+x,tId=(n,x)=>'TERM-RC'+n+'-'+x;
const save=(p,bytes,gen)=>{if(gen&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),bytes,'Stale '+p);};
function previous(n,dir,pin){
  const folder=join(dir,'rc-'+n+'-2025'),lockBytes=readFileSync(join(folder,'projection-lock.json'));assert.equal(hash(lockBytes),pin);
  const lock=JSON.parse(lockBytes),rb=readFileSync(join(folder,'report.json'));assert.equal(hash(rb),lock.reportSha256);
  for(const [file,digest] of Object.entries(lock.snapshots??{}))assert.equal(hash(readFileSync(join(folder,file))),digest);
  return {report:JSON.parse(rb),artifacts:Object.entries(lock.artifacts??{}).map(([file,digest])=>{const b=readFileSync(join(folder,file));assert.equal(hash(b),digest);return {file,digest,artifact:parse(b.toString())};})};
}
function pilots(n){
  const result=new Map();
  for(const [phase,dir,pin] of [['REG16','regulatory-experimental',pins.reg16Locks[n]],['REG17','regulatory-expansion',pins.reg17Locks[n]]]){
    for(const a of previous(n,resolve(work,'../'+dir),pin).artifacts){
      const id=a.artifact.spec.sourceCandidate;assert.ok(!result.has(id));result.set(id,{phase,...a});
    }
  }
  assert.equal(result.size,n===16?9:8);return result;
}
function convert(n,e){
  switch(e.op){case 'fact':return {op:e.op,factRef:fId(n,e.fact),bindings:e.bindings};
    case 'not':return {op:e.op,operand:convert(n,e.operand)};
    case 'all':case 'any':return {op:e.op,operands:e.operands.map(x=>convert(n,x))};
    case 'implies':return {op:e.op,antecedent:convert(n,e.antecedent),consequent:convert(n,e.consequent)};
    case 'forall':case 'exists':return {op:e.op,variable:e.variable,conceptRef:tId(n,e.concept),body:convert(n,e.body)};
    default:throw Error('Unexpected special expression '+e.op);
  }
}
export function build(n,model,ctx,names){
  const old=pilots(n),prior=model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization'),existing=new Set(prior.map(a=>a.artifact.spec.sourceIdentity.candidateId));
  assert.equal(prior.length,4);assert.equal(existing.size,prior.length);
  assert.ok([...existing].every(x=>old.has(x)));
  const remaining=[...old.keys()].filter(x=>!existing.has(x));same(remaining,expected[n]);
  const byId=new Map(model.artifacts.map(x=>[x.artifact.metadata.id,x])),idx=names.indexes.get(n);
  return remaining.map(id=>{
    const p=old.get(id),ps=p.artifact.spec,m=ps.model,br=byId.get(ps.target.ref),ts=br.artifact.spec,si=ts.sourceIdentity,alias=idx.byId.get(id);
    assert.equal(br.digest,ps.target.digest);assert.equal(si.identifier,id);assert.equal(si.sourceLocator,ps.sourceLocator);assert.equal(si.sourceTextSha256,ps.sourceTextSha256);
    assert.equal(ts.modality,ps.modality);assert.deepEqual(ts.review.limitations,ps.originalLimitations);assert.deepEqual(ts.review.questionRefs,ps.questionRefs);assert.equal(alias.canonicalName,ps.canonicalCandidate);
    assert.equal(Object.keys(m.eventTypes).length,0);assert.ok(!m.exclusiveFacts?.length);
    if(ctx.source){const s=ctx.source.get(id);assert.equal(s.formalizationStatus,'partial');assert.equal(s.modality,ts.modality);assert.deepEqual(s.limitations,ts.review.limitations);assert.equal(s.sourceFragment,si.sourceLocator.split('#')[1]);}
    const name=canonical(idx.act,alias.fragmentRefs,'regra',m.title,'prd-reg23-native-pilot-completion',id,names.g);
    return {file:'formalizations/'+name+'.yaml',prior:{phase:p.phase,file:p.file,digest:p.digest},sourceModel:m,priorCases:ps.cases,
      artifact:{apiVersion:'prd.devcomputaria/v1alpha1',kind:'RuleFormalization',metadata:{id:'RFORM-'+name,title:m.title,status:'draft'},spec:{
        profile:'sbvr-typed/v3',target:ps.target,sourceIdentity:{candidateId:id,sourceRevision:si.revision,sourceLocator:si.sourceLocator,sourceTextSha256:si.sourceTextSha256,canonicalCandidate:alias.canonicalName},
        branches:m.branches.map(b=>({id:b.id,sourceFragmentRef:si.sourceLocator.split('#')[1],modality:ts.modality,bind:b.bind.map(q=>({variable:q.variable,conceptRef:tId(n,q.concept)})),
          ...(b.when?{when:convert(n,b.when)}:{}),...(b.unless?{unless:convert(n,b.unless)}:{}),assertion:convert(n,b.assertion)})),
        review:{status:'pending'},claim:'candidate-factual-observation-only',strictGate:'blocked',limitations:[...new Set([...ts.review.limitations,...m.limitations,'REG23: experimental recorte migrated to native candidate; own source fragment only, no additional legal interpretation or Evidence.'])],questionRefs:ts.review.questionRefs}}};
  });
}
function reexecuteNew(n,model,o,names){
  const id=o.artifact.metadata.id,desc=describeObservation(model,id),m=o.sourceModel,candidate=o.artifact.spec.sourceIdentity.candidateId;
  assert.deepEqual(desc.types,m.types.map(t=>tId(n,t)).sort());
  assert.deepEqual(desc.predicates,Object.fromEntries(Object.entries(m.predicates).map(([f,s])=>[fId(n,f),Object.fromEntries(Object.entries(s).map(([r,t])=>[r,tId(n,t)]))])));
  assert.equal(o.priorCases.length,5);assert.equal(new Set(o.priorCases.map(c=>c.id)).size,5);
  const cases=o.priorCases.map(c=>{
    assert.ok(!c.expectedError);assert.deepEqual(c.events,[]);
    const input={schemaVersion:desc.schemaVersion,formalization:desc.formalization,datasetKind:'synthetic',
      snapshot:{domains:Object.fromEntries(Object.entries(c.domains).map(([k,v])=>[tId(n,k),v])),facts:c.facts.map(f=>({...f,fact:fId(n,f.fact)})),events:[]}};
    const r=observeCandidate(model,id,input);assert.equal(r.strictGate,'blocked');assert.equal(r.operationalEvidence,'not-collected');
    assert.deepEqual(r.observations,c.expected,candidate+'/'+c.id);assert.deepEqual(r.incompleteBranches,c.expectedIncompleteBranches);
    return {id:c.id,input,expected:{observations:c.expected,incompleteBranches:c.expectedIncompleteBranches},observed:{observations:r.observations,incompleteBranches:r.incompleteBranches,snapshotDigest:r.snapshotDigest}};
  });
  const idx=names.indexes.get(n),alias=idx.byId.get(candidate),ex=cases[0];
  const examplePath='snapshots/'+canonical(idx.act,alias.fragmentRefs,'cenario','snapshot sintetico '+candidate+' '+ex.id,'prd-reg23-native-pilot-completion',candidate+':'+ex.id,names.g)+'.json';
  return {candidateId:candidate,formalization:desc.formalization,businessRule:desc.businessRule,prior:o.prior,caseOrigin:'prior-experimental-parity',examplePath,cases};
}
export function reexecutePrevious(n,model){
  const r21=previous(n,obs,pins.reg21Locks[n]).report,r22=previous(n,ext,pins.reg22Locks[n]).report;
  let ok=0,expectedRejected=0,observations=0,parity=0,corrected=0;
  for(const c of r21.candidates)for(const v of c.cases){
    const r=observeCandidate(model,v.input.formalization.ref,v.input);
    assert.deepEqual(r.observations,v.expected.observations);assert.deepEqual(r.incompleteBranches,v.expected.incompleteBranches);
    assert.equal(r.strictGate,'blocked');ok++;observations+=r.observations.length;
    if(c.caseOrigin==='new-corrected-composition')corrected++;else parity++;
  }
  for(const v of r22.cases){
    if(v.expectedRejection){assert.throws(()=>observeCandidate(model,v.input.formalization.ref,v.input),e=>e.code==='INVALID_OBSERVATION_SNAPSHOT'&&e.message.includes(v.expectedRejection));expectedRejected++;}
    else{const r=observeCandidate(model,v.input.formalization.ref,v.input);assert.deepEqual(r.observations,v.expected.observations);assert.deepEqual(r.incompleteBranches,v.expected.incompleteBranches);ok++;observations+=r.observations.length;}
    parity++;
  }
  return {total:ok+expectedRejected,observations,expectedRejected,parity,corrected};
}
export function check(repo,gen=false){
  assert.ok(!gen||repo,'External pinned source required');const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg23-'));
  try{return {sourceVerification:repo?'external-pinned-catalog':'offline-pinned-projection',resolutions:[16,17].map(n=>{
    const {service,model}=reg22(n,join(tmp,'base-'+n)),ctx=verifySource(n,repo),outputs=build(n,model,ctx,names),folder=join(work,'rc-'+n+'-2025');
    const combined=service.compile([...service.workspace.productFiles(),...outputs.map(o=>({path:'product/'+o.file,text:yaml(o.artifact)}))]);
    assert.ok(!combined.diagnostics.some(d=>d.severity==='error'),JSON.stringify(combined.diagnostics.filter(d=>d.severity==='error')));
    assert.equal(combined.artifacts.length,model.artifacts.length+outputs.length);assert.throws(()=>service.assertValid(combined,true));
    for(const a of model.artifacts)assert.equal(combined.artifacts.find(x=>x.artifact.metadata.id===a.artifact.metadata.id).digest,a.digest);
    const rr=combined.artifacts.filter(x=>x.artifact.kind==='ReviewRecord');for(const r of rr)for(const t of r.artifact.spec.targets)assert.equal(combined.artifacts.find(x=>x.artifact.metadata.id===t.ref).digest,t.digest);
    assert.deepEqual(service.testModel(combined),service.testModel(model));
    const rforms=combined.artifacts.filter(x=>x.artifact.kind==='RuleFormalization');same(rforms.map(x=>x.artifact.spec.sourceIdentity.candidateId),pilots(n).keys());
    const old=reexecutePrevious(n,combined),candidates=outputs.map(o=>reexecuteNew(n,combined,o,names)),addedCases=candidates.reduce((s,x)=>s+x.cases.length,0);
    const addedObservations=candidates.reduce((s,x)=>s+x.cases.reduce((sum,c)=>sum+c.observed.observations.length,0),0);
    const files=Object.fromEntries(outputs.map(o=>[o.file,yaml(o.artifact)]));
    for(const [p,b] of Object.entries(files))save(join(folder,p),b,gen);
    same(readdirSync(join(folder,'formalizations')),Object.keys(files).map(p=>p.slice(15)));
    for(const c of candidates)save(join(folder,c.examplePath),json(c.cases[0].input),gen);
    const historicalTotal=pilots(n).size*5,parity=old.parity+addedCases;
    const report={schemaVersion:'regulatory-native-pilot-completion-report/v1',sourcePin,pins,resolution:n,strictGate:'blocked',reviewStatus:'pending',operationalEvidence:'not-collected',
      preservedArtifacts:model.artifacts.length,reviewRecords:rr.length,historicalDecisionCases:service.testModel(model).tests.length,
      priorRform:4,addedRform:outputs.length,totalRform:rforms.length,newPriorCases:addedCases,previousReexecuted:old.total,
      totalCasesNative:old.total+addedCases,historicalExperimentalCases:historicalTotal,historicalParityCases:parity,historicalCasesNotClaimedParity:historicalTotal-parity,
      newCorrectedCases:old.corrected,observations:old.observations+addedObservations,expectedRejections:old.expectedRejected,candidates};
    save(join(folder,'report.json'),json(report),gen);
    const lock={schemaVersion:'regulatory-native-pilot-completion-lock/v1',sourcePin,pins,resolution:n,reportSha256:hash(json(report)),artifacts:Object.fromEntries(Object.entries(files).map(([p,b])=>[p,hash(b)])),
      snapshots:Object.fromEntries(candidates.map(c=>[c.examplePath,hash(json(c.cases[0].input))]))};
    save(join(folder,'projection-lock.json'),json(lock),gen);
    const {candidates:_discard,...summary}=report;return summary;
  })};}finally{rmSync(tmp,{recursive:true,force:true});}
}
export function materialize(n,out){
  assert.ok([16,17].includes(n)&&!existsSync(out));reg22(n,out);
  const folder=join(work,'rc-'+n+'-2025'),lock=load(join(folder,'projection-lock.json'));
  for(const [file,digest] of Object.entries(lock.artifacts)){const bytes=readFileSync(join(folder,file));assert.equal(hash(bytes),digest);const p=join(out,'product',file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,bytes,{flag:'wx'});}
  const service=services(out);assert.equal(service.validate(false).valid,true);assert.equal(service.validate(true).valid,false);
  return {service,model:service.load()};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));else if(mode==='--generate'&&arg)console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out){const {model}=materialize(Number(arg),resolve(out));console.log(json({resolution:Number(arg),formalizations:model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization').length,strictGate:'blocked'}));}
  else throw Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIRECTORY');
}
