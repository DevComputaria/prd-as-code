import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg21} from '../regulatory-native-observation/project.mjs';
import {services} from '../../dist/bootstrap.js';
import {describeObservation,observeCandidate} from '../../dist/domain/sbvr-native-observation.js';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';
const work=fileURLToPath(new URL('.',import.meta.url)),prior=resolve(work,'../regulatory-native-observation'),exper=resolve(work,'../regulatory-experimental');
const pins={merge:'bc269aaf47771ac522b1a06d727912476c8bc5cb',
  nativeObservationLocks:{16:'b6643d7eb306326ee4a4a9fc69e6a4fdbb92547ae268b0be53b073f88e44a013',17:'b430f8b9c4977badf883a6c13b9986ea75cdd82b4f4597f1a19444e9d12b6935'},
  experimentalLocks:{16:'4f39f2d1b6867bac1a482d4136e1507c5ec46ad5bdcca66b91a23bbc2d6500bc',17:'8f43896bb1c938c2069fc807539c3b96af7911dde84fa42d1a3ae15b0fdf0eba'}};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0}),load=p=>JSON.parse(readFileSync(p,'utf8'));
const save=(p,b,gen)=>{if(gen&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,b,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),b,'Stale '+p);};
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const factId=(n,x)=>'FACT-RC'+n+'-'+x,termId=(n,x)=>'TERM-RC'+n+'-'+x,eventId=(n,x)=>'EVENT-RC'+n+'-'+x;
function priorArtifacts(n,dir,pin){
  const folder=join(dir,'rc-'+n+'-2025'),lockBytes=readFileSync(join(folder,'projection-lock.json'));assert.equal(hash(lockBytes),pin);
  const lock=JSON.parse(lockBytes);assert.equal(hash(readFileSync(join(folder,'report.json'))),lock.reportSha256);
  for(const [p,h] of Object.entries(lock.snapshots??{}))assert.equal(hash(readFileSync(join(folder,p))),h);
  return Object.entries(lock.artifacts??{}).map(([file,digest])=>{const bytes=readFileSync(join(folder,file));assert.equal(hash(bytes),digest);return {file,digest,artifact:parse(bytes.toString())};});
}
function convert(n,e,sel){
  switch(e.op){
    case 'fact':return {op:e.op,factRef:factId(n,e.fact),bindings:e.bindings};
    case 'not':return {op:e.op,operand:convert(n,e.operand,sel)};
    case 'all':case 'any':return {op:e.op,operands:e.operands.map(x=>convert(n,x,sel))};
    case 'implies':return {op:e.op,antecedent:convert(n,e.antecedent,sel),consequent:convert(n,e.consequent,sel)};
    case 'forall':case 'exists':return {op:e.op,variable:e.variable,conceptRef:termId(n,e.concept),body:convert(n,e.body,sel)};
    case 'elapsedDays':{
      const t=sel.temporal;assert.equal(e.maxDays,t.maxDays);assert.equal(e.policy,t.policy);assert.equal(e.start.event,t.startEvent);assert.equal(e.end.event,t.endEvent);
      return {op:e.op,constraintRef:t.id,start:{eventRef:eventId(n,e.start.event),bindings:e.start.bindings},end:{eventRef:eventId(n,e.end.event),bindings:e.end.bindings}};
    }
    default:throw new Error('Unsupported native expression '+e.op);
  }
}
export function build(n,model,ctx,names){
  const sel=load(join(work,'rc'+n+'-selection.json'));assert.equal(sel.phase,'reg16');
  const prev=priorArtifacts(n,exper,pins.experimentalLocks[n]).find(x=>x.artifact.spec.sourceCandidate===sel.candidateId),ps=prev.artifact.spec,m=ps.model;
  const byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a])),target=byId.get(ps.target.ref),ts=target.artifact.spec,si=ts.sourceIdentity,alias=names.indexes.get(n).byId.get(sel.candidateId);
  assert.equal(target.digest,ps.target.digest);assert.equal(si.identifier,sel.candidateId);assert.equal(si.sourceLocator,ps.sourceLocator);assert.equal(si.sourceTextSha256,ps.sourceTextSha256);assert.equal(alias.canonicalName,ps.canonicalCandidate);
  assert.deepEqual(ts.review.limitations,ps.originalLimitations);assert.deepEqual(ts.review.questionRefs,ps.questionRefs);
  const f=si.sourceLocator.split('#')[1],name=canonical(names.indexes.get(n).act,alias.fragmentRefs,'regra',m.title,'prd-reg22-native-extensions',sel.candidateId,names.g);
  if(ctx.source){const source=ctx.source.get(sel.candidateId);assert.equal(source.sourceFragment,f);assert.deepEqual(source.limitations,ts.review.limitations);}
  let extension={};
  if(sel.exclusiveGroups){
    assert.deepEqual(sel.exclusiveGroups.map(g=>g.facts),m.exclusiveFacts);assert.ok(sel.exclusiveGroups.every(g=>g.sourceFragmentRef===f));
    extension={exclusiveGroups:sel.exclusiveGroups.map(g=>({...g,facts:g.facts.map(x=>factId(n,x))}))};
  }else{
    const t=sel.temporal;assert.ok(ts.temporal.some(x=>JSON.stringify(x)===JSON.stringify(t.documentary)));
    assert.equal(t.sourceFragmentRef,f);same(Object.keys(sel.eventFacts),Object.keys(m.eventTypes));
    for(const [ev,fact] of Object.entries(sel.eventFacts)){
      assert.deepEqual(m.eventTypes[ev],m.predicates[fact]);
      const roles=byId.get(factId(n,fact)).artifact.spec.roles;
      assert.deepEqual(roles.reduce((a,r)=>({...a,[r.name]:r.conceptRef}),{}),Object.fromEntries(Object.entries(m.eventTypes[ev]).map(([k,v])=>[k,termId(n,v)])));
    }
    const {startEvent,endEvent,...record}=t;
    extension={eventTypes:Object.entries(sel.eventFacts).map(([ev,fact])=>({id:eventId(n,ev),factRef:factId(n,fact),sourceFragmentRef:f})),
      temporalTests:[{...record,startEventRef:eventId(n,startEvent),endEventRef:eventId(n,endEvent)}]};
  }
  const a={apiVersion:'prd.devcomputaria/v1alpha1',kind:'RuleFormalization',metadata:{id:'RFORM-'+name,title:m.title,status:'draft'},spec:{
    profile:'sbvr-typed/v3',target:ps.target,sourceIdentity:{candidateId:si.identifier,sourceRevision:si.revision,sourceLocator:si.sourceLocator,sourceTextSha256:si.sourceTextSha256,canonicalCandidate:alias.canonicalName},
    branches:m.branches.map(b=>({id:b.id,sourceFragmentRef:f,modality:ts.modality,bind:b.bind.map(q=>({variable:q.variable,conceptRef:termId(n,q.concept)})),
      ...(b.when?{when:convert(n,b.when,sel)}:{}),...(b.unless?{unless:convert(n,b.unless,sel)}:{}),assertion:convert(n,b.assertion,sel)})),
    review:{status:'pending'},claim:'candidate-factual-observation-only',strictGate:'blocked',
    limitations:[...new Set([...ts.review.limitations,...m.limitations,'NATIVE-04: synthetic observations only; no legal deadline, approval or operational evidence.'])],questionRefs:ts.review.questionRefs,...extension}};
  return {file:'formalizations/'+name+'.yaml',artifact:a,experimental:{file:prev.file,digest:prev.digest},cases:ps.cases,rationale:sel.rationale};
}
export function check(repo,gen=false){
  assert.ok(!gen||repo,'External pinned source required');const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg22-'));
  try{return {sourceVerification:repo?'external-pinned-catalog':'offline-pinned-projection',resolutions:[16,17].map(n=>{
    priorArtifacts(n,prior,pins.nativeObservationLocks[n]);
    const {service,model}=reg21(n,join(tmp,'base-'+n)),folder=join(work,'rc-'+n+'-2025'),ctx=verifySource(n,repo),o=build(n,model,ctx,names),bytes=yaml(o.artifact);
    const m=service.compile([...service.workspace.productFiles(),{path:'product/'+o.file,text:bytes}]);
    assert.ok(!m.diagnostics.some(d=>d.severity==='error'),JSON.stringify(m.diagnostics.filter(d=>d.severity==='error')));
    assert.equal(m.artifacts.length,model.artifacts.length+1);
    for(const a of model.artifacts)assert.equal(m.artifacts.find(x=>x.artifact.metadata.id===a.artifact.metadata.id).digest,a.digest);
    const rr=m.artifacts.filter(x=>x.artifact.kind==='ReviewRecord');for(const r of rr)for(const t of r.artifact.spec.targets)assert.equal(m.artifacts.find(x=>x.artifact.metadata.id===t.ref).digest,t.digest);
    assert.deepEqual(service.testModel(m),service.testModel(model));assert.throws(()=>service.assertValid(m,true));
    const description=describeObservation(m,o.artifact.metadata.id);assert.equal(o.cases.length,5);
    const cases=o.cases.map(c=>{
      const input={schemaVersion:description.schemaVersion,formalization:description.formalization,datasetKind:'synthetic',
        snapshot:{domains:Object.fromEntries(Object.entries(c.domains).map(([k,v])=>[termId(n,k),v])),facts:c.facts.map(x=>({...x,fact:factId(n,x.fact)})),events:c.events.map(x=>({...x,event:eventId(n,x.event)}))}};
      if(c.expectedError){
        assert.throws(()=>observeCandidate(m,o.artifact.metadata.id,input),e=>e.code==='INVALID_OBSERVATION_SNAPSHOT'&&e.message.includes(c.expectedError));
        return {id:c.id,input,expectedRejection:c.expectedError,observedRejection:'INVALID_OBSERVATION_SNAPSHOT'};
      }
      const r=observeCandidate(m,o.artifact.metadata.id,input);assert.deepEqual(r.observations,c.expected);assert.deepEqual(r.incompleteBranches,c.expectedIncompleteBranches);assert.equal(r.strictGate,'blocked');
      return {id:c.id,input,expected:{observations:c.expected,incompleteBranches:c.expectedIncompleteBranches},observed:{observations:r.observations,incompleteBranches:r.incompleteBranches}};
    });
    const first=cases.find(c=>!c.expectedRejection),alias=names.indexes.get(n).byId.get(o.artifact.spec.sourceIdentity.candidateId);
    const example='snapshots/'+canonical(names.indexes.get(n).act,alias.fragmentRefs,'cenario','snapshot sintetico '+o.artifact.spec.sourceIdentity.candidateId+' '+first.id,'prd-reg22-native-extension',o.artifact.metadata.id+':'+first.id,names.g)+'.json';
    save(join(folder,o.file),bytes,gen);save(join(folder,example),json(first.input),gen);
    const report={schemaVersion:'regulatory-native-04-report/v1',sourcePin,pins,resolution:n,stage:'NATIVE-04',strictGate:'blocked',claim:'synthetic-factual-observation-only',
      nativeExtensions:n===16?'explicit-exclusivity':'documentary-synthetic-temporal',priorArtifacts:model.artifacts.length,added:1,reviewRecords:rr.length,historicalDecisionCases:service.testModel(model).tests.length,
      priorCasesReexecuted:cases.length,observations:cases.reduce((a,c)=>a+(c.observed?.observations.length??0),0),expectedRejections:cases.filter(c=>c.expectedRejection).length,
      formalization:description.formalization,target:o.artifact.spec.target,experimental:o.experimental,rationale:o.rationale,snapshotContract:description,example,cases};
    save(join(folder,'report.json'),json(report),gen);
    const lock={schemaVersion:'regulatory-native-04-lock/v1',sourcePin,pins,resolution:n,selectionSha256:hash(readFileSync(join(work,'rc'+n+'-selection.json'))),reportSha256:hash(json(report)),artifacts:{[o.file]:hash(bytes)},snapshots:{[example]:hash(json(first.input))}};
    save(join(folder,'projection-lock.json'),json(lock),gen);
    const {cases:_cases,...summary}=report;return summary;
  })};}finally{rmSync(tmp,{recursive:true,force:true});}
}
export function materialize(n,out){
  assert.ok([16,17].includes(n)&&!existsSync(out));reg21(n,out);
  const folder=join(work,'rc-'+n+'-2025'),lock=load(join(folder,'projection-lock.json'));
  for(const [file,digest] of Object.entries(lock.artifacts)){const b=readFileSync(join(folder,file));assert.equal(hash(b),digest);const p=join(out,'product',file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,b,{flag:'wx'});}
  const svc=services(out);assert.equal(svc.validate(false).valid,true);assert.equal(svc.validate(true).valid,false);return {service:svc,model:svc.load()};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));else if(mode==='--generate'&&arg)console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out){const {model}=materialize(Number(arg),resolve(out));console.log(json({resolution:Number(arg),formalizations:model.artifacts.filter(x=>x.artifact.kind==='RuleFormalization').length,strictGate:'blocked'}));}
  else throw Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIRECTORY');
}
