import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {services} from '../../dist/bootstrap.js';
import {describeObservation,observeCandidate} from '../../dist/domain/sbvr-native-observation.js';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url)),native=resolve(work,'../regulatory-native-v3'),composition=resolve(work,'../regulatory-native-composition'),experimental=resolve(work,'../regulatory-expansion');
const pins={merge:'05665c446b7959ad3793eb7e81e6831fa05b2044',
  nativeLocks:{16:'341d9c6d24d78f728017055cffcf3b169dd1e9abc11c0cf7393b453beb52abee',17:'caa0386ca6f78d1cb90616847d3f443978cd705a571bfbf460a3b924b66e7d8c'},
  compositionLocks:{16:'2f049b76a138bbf91cb35beb8560e274d21504b1ce2960b0b1ca1df8552e93c5',17:'d0c414b44b260fa1141783980ba9906c74b34b756672098197124b2506405ef9'},
  experimentalLocks:{16:'70ba5bcad842a3de4b73a687464e0998351411292e3e6d58d131a6cfa81318f4',17:'88331f38a667d3a6cc385f11ab8192cbb672a83d777d90c56126c3b500840fa7'}};
const json=x=>JSON.stringify(x,null,2)+'\n',load=p=>JSON.parse(readFileSync(p,'utf8'));
const save=(p,b,gen)=>{if(gen&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,b,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),b,'Stale '+p);};
function previous(n,dir,lockHash){
  const d=join(dir,'rc-'+n+'-2025'),l=readFileSync(join(d,'projection-lock.json'));assert.equal(hash(l),lockHash);
  const lock=JSON.parse(l);assert.equal(hash(readFileSync(join(d,'report.json'))),lock.reportSha256);
  return Object.entries(lock.artifacts).map(([file,digest])=>{const bytes=readFileSync(join(d,file));assert.equal(hash(bytes),digest);return {file,digest,bytes,artifact:parse(bytes.toString())};});
}
export function materialize(n,out){
  assert.ok([16,17].includes(n)&&!existsSync(out));reg14(n,out);
  for(const entry of [...previous(n,native,pins.nativeLocks[n]),...previous(n,composition,pins.compositionLocks[n])]){
    const p=join(out,'product',entry.file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,entry.bytes,{flag:'wx'});
  }
  const svc=services(out),v=svc.validate(false);assert.equal(v.valid,true);assert.equal(svc.validate(true).valid,false);
  return {service:svc,model:v.model};
}
function adaptSnapshot(n,description,c){
  assert.deepEqual(c.events,[]);
  return {schemaVersion:description.schemaVersion,formalization:description.formalization,datasetKind:'synthetic',
    snapshot:{domains:Object.fromEntries(Object.entries(c.domains).map(([k,v])=>['TERM-RC'+n+'-'+k,v])),
      facts:c.facts.map(f=>({...f,fact:'FACT-RC'+n+'-'+f.fact})),events:[]}};
}
export function casesFor(n,model,names){
  const exp=previous(n,experimental,pins.experimentalLocks[n]),models=new Map(exp.map(x=>[x.artifact.spec.sourceCandidate,x]));
  const rforms=model.artifacts.filter(x=>x.artifact.kind==='RuleFormalization');
  assert.equal(rforms.length,3);const candidates=[];
  const corrected=readFileSync(join(work,'rc17-corrected-cases.json'));
  for(const s of rforms){
    const candidate=s.artifact.spec.sourceIdentity.candidateId,prior=models.get(candidate);
    const correctedRC17=candidate==='RC17-art-10-caput-base';
    const c=correctedRC17?JSON.parse(corrected):prior.artifact.spec.cases;
    const description=describeObservation(model,s.artifact.metadata.id);
    assert.deepEqual(description.types,[...prior.artifact.spec.model.types].map(x=>'TERM-RC'+n+'-'+x).sort());
    assert.deepEqual(description.predicates,Object.fromEntries(Object.entries(prior.artifact.spec.model.predicates).map(([k,v])=>['FACT-RC'+n+'-'+k,Object.fromEntries(Object.entries(v).map(([r,t])=>[r,'TERM-RC'+n+'-'+t]))])));
    assert.equal(c.length,correctedRC17?8:5);assert.equal(new Set(c.map(x=>x.id)).size,c.length);
    const cases=c.map(x=>{
      assert.ok(!x.expectedError,'Current native fixture selection uses observed cases');
      const input=adaptSnapshot(n,description,x),result=observeCandidate(model,s.artifact.metadata.id,input);
      assert.deepEqual(result.observations,x.expected,candidate+'/'+x.id);assert.deepEqual(result.incompleteBranches,x.expectedIncompleteBranches);
      assert.equal(result.strictGate,'blocked');assert.equal(result.claim,'synthetic-factual-observation-only');assert.equal(result.operationalEvidence,'not-collected');
      return {id:x.id,input,expected:{observations:x.expected,incompleteBranches:x.expectedIncompleteBranches},observed:{observations:result.observations,incompleteBranches:result.incompleteBranches}};
    });
    const idx=names.indexes.get(n),alias=idx.byId.get(candidate);
    const example=canonical(idx.act,alias.fragmentRefs,'cenario','snapshot sintetico '+candidate+' '+cases[0].id,'prd-reg21-native-observation',candidate+':'+cases[0].id,names.g);
    candidates.push({candidateId:candidate,formalization:description.formalization,businessRule:description.businessRule,
      caseOrigin:correctedRC17?'new-corrected-composition':'prior-experimental-parity',
      experimentalReference:{file:prior.file,digest:prior.digest,priorParity:!correctedRC17},
      ...(correctedRC17?{correctedCasesSha256:hash(corrected)}:{}),
      snapshotContract:description,examplePath:'snapshots/'+example+'.json',cases});
  }
  return candidates;
}
export function check(repo,gen=false){
  assert.ok(!gen||repo,'External pinned source required');const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg21-'));
  try{return {sourceVerification:repo?'external-pinned-catalog':'offline-pinned-projection',resolutions:[16,17].map(n=>{
    verifySource(n,repo);const {service,model}=materialize(n,join(tmp,'base-'+n)),folder=join(work,'rc-'+n+'-2025');
    const before=model.artifacts.map(x=>[x.artifact.metadata.id,x.digest]),priorCases=service.testModel(model),candidates=casesFor(n,model,names);
    for(const c of candidates)save(join(folder,c.examplePath),json(c.cases[0].input),gen);
    const rr=model.artifacts.filter(a=>a.artifact.kind==='ReviewRecord');for(const r of rr)for(const t of r.artifact.spec.targets)assert.equal(model.artifacts.find(x=>x.artifact.metadata.id===t.ref).digest,t.digest);
    assert.deepEqual(service.load().artifacts.map(x=>[x.artifact.metadata.id,x.digest]),before);
    assert.deepEqual(service.testModel(service.load()),priorCases);assert.equal(service.validate(true).valid,false);
    const parity=candidates.filter(c=>c.caseOrigin==='prior-experimental-parity').reduce((sum,c)=>sum+c.cases.length,0),
      corrected=candidates.filter(c=>c.caseOrigin==='new-corrected-composition').reduce((sum,c)=>sum+c.cases.length,0),
      observations=candidates.reduce((sum,c)=>sum+c.cases.reduce((x,k)=>x+k.observed.observations.length,0),0);
    const report={schemaVersion:'regulatory-native-03-report/v1',sourcePin,pins,resolution:n,stage:'NATIVE-03',formalizations:candidates.length,priorCasesReexecuted:parity,newCorrectedCases:corrected,observations,
      preservedArtifacts:before.length,reviewRecords:rr.length,historicalDecisionCases:priorCases.tests.length,strictGate:'blocked',claim:'synthetic-factual-observation-only',operationalEvidence:'not-collected',candidates};
    save(join(folder,'report.json'),json(report),gen);
    const lock={schemaVersion:'regulatory-native-03-lock/v1',sourcePin,pins,resolution:n,reportSha256:hash(json(report)),correctedCasesSha256:hash(readFileSync(join(work,'rc17-corrected-cases.json'))),
      snapshots:Object.fromEntries(candidates.map(c=>[c.examplePath,hash(json(c.cases[0].input))]))};
    save(join(folder,'projection-lock.json'),json(lock),gen);
    const {candidates:_discard,...summary}=report;return summary;
  })};}finally{rmSync(tmp,{recursive:true,force:true});}
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));else if(mode==='--generate'&&arg)console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out){const {model}=materialize(Number(arg),resolve(out));console.log(json({resolution:Number(arg),formalizations:model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization').map(a=>({ref:a.artifact.metadata.id,digest:a.digest})),strictGate:'blocked'}));}
  else throw Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIRECTORY');
}
