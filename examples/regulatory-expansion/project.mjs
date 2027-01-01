import assert from 'node:assert/strict';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {stringify,parse} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {readContract} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource,verifyPilot,evaluateRegistered} from '../regulatory-experimental/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url));
const prior=resolve(work,'../regulatory-experimental');
const parentPin={merge:'0513547317c5f369a5ab7769f90f53b05818b87b',
  locks:{16:'4f39f2d1b6867bac1a482d4136e1507c5ec46ad5bdcca66b91a23bbc2d6500bc',17:'8f43896bb1c938c2069fc807539c3b96af7911dde84fa42d1a3ae15b0fdf0eba'}};
const json=x=>JSON.stringify(x,null,2)+'\n';
const load=path=>JSON.parse(readFileSync(path,'utf8'));
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
function save(path,bytes,generate){
  if(generate&&!existsSync(path)){mkdirSync(dirname(path),{recursive:true});writeFileSync(path,bytes,{flag:'wx'});}
  else assert.equal(readFileSync(path,'utf8'),bytes,'Stale artifact: '+path);
}
function priorCandidates(n){
  const folder=join(prior,'rc-'+n+'-2025');
  const lockBytes=readFileSync(join(folder,'projection-lock.json'));
  assert.equal(hash(lockBytes),parentPin.locks[n],'REG16 lock changed');
  const lock=JSON.parse(lockBytes);
  const pilotsBytes=readFileSync(join(prior,'rc'+n+'-pilots.json'));
  assert.equal(hash(pilotsBytes),lock.pilotsSha256);
  assert.equal(hash(readFileSync(join(folder,'report.json'))),lock.reportSha256);
  same(readdirSync(join(folder,'models')),Object.keys(lock.artifacts).map(x=>x.slice(7)));
  const ids=new Set();
  for(const [file,digest] of Object.entries(lock.artifacts)){
    const bytes=readFileSync(join(folder,file));assert.equal(hash(bytes),digest);
    ids.add(parse(bytes.toString()).spec.sourceCandidate);
  }
  same(ids,JSON.parse(pilotsBytes).map(x=>x.candidateId));
  return ids;
}
const nonempty=x=>typeof x==='string'&&x.trim().length>0;
export function selectCoverage(n,matrix,priorIds,pilots,selection){
  const eligible=[...matrix.values()].filter(x=>x.categoryActions.some(a=>a.workstream==='profile-engineering'));
  assert.equal(eligible.length,n===16?84:10);
  const ids=new Set(eligible.map(x=>x.candidateId)),selected=new Map(),deferred=new Map();
  assert.ok(Array.isArray(selection.selected)&&Array.isArray(selection.deferred));
  assert.ok(pilots.length>=1);
  for(const x of selection.selected){
    assert.ok(ids.has(x.candidateId)&&!priorIds.has(x.candidateId)&&!selected.has(x.candidateId),'invalid selection: '+x.candidateId);
    assert.ok(nonempty(x.improvement)&&Array.isArray(x.remainingLimitations)&&x.remainingLimitations.length>0&&x.remainingLimitations.every(nonempty));
    selected.set(x.candidateId,x);
  }
  same(selected.keys(),pilots.map(x=>x.candidateId));
  assert.equal(new Set(pilots.map(x=>x.candidateId)).size,pilots.length);
  for(const x of selection.deferred){
    assert.ok(ids.has(x.candidateId)&&!priorIds.has(x.candidateId)&&!selected.has(x.candidateId)&&!deferred.has(x.candidateId),'invalid deferred: '+x.candidateId);
    assert.ok(nonempty(x.reason));deferred.set(x.candidateId,x);
  }
  const rows=eligible.map(x=>{
    const id=x.candidateId,choice=selected.get(id),later=deferred.get(id);
    const disposition=choice?'new-experimental-slice':priorIds.has(id)?'prior-experimental-slice':later?'deferred-after-selection-review':'not-selected-this-batch';
    return {candidateId:id,canonicalCandidate:x.canonicalCandidate,target:x.target,disposition,
      originalLimitations:x.remainingLimitations,questionRefs:x.questionRefs,
      ...(choice?{improvement:choice.improvement,remainingLimitations:choice.remainingLimitations}:later?{reason:later.reason}:{}),
      reviewStatus:'pending',strictGate:'blocked'};
  });
  const count=d=>rows.filter(x=>x.disposition===d).length;
  return {eligible:rows.length,priorExperimental:count('prior-experimental-slice'),newExperimental:count('new-experimental-slice'),
    deferredAfterSelectionReview:count('deferred-after-selection-review'),notSelectedThisBatch:count('not-selected-this-batch'),
    residualNativePartial:matrix.size,rows};
}
export function check(repo,generate=false){
  assert.ok(!generate||repo,'External pinned LexFlow source required');
  const contract=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg17-'));
  try{
    return {sourceVerification:repo?'external-pinned-git':'offline-native-snapshot',resolutions:[16,17].map(n=>{
      const base=join(tmp,'reg14-'+n);reg14(n,base);const svc=services(base),v=svc.validate(false);
      assert.equal(v.valid,true);assert.equal(svc.validate(true).valid,false);
      const ctx=verifySource(n,repo),priorIds=priorCandidates(n);
      const pilotPath=join(work,'rc'+n+'-pilots.json'),selectionPath=join(work,'rc'+n+'-selection.json');
      const pilots=load(pilotPath),selection=load(selectionPath);
      const coverage=selectCoverage(n,ctx.matrix,priorIds,pilots,selection);
      const outputs=pilots.map(p=>verifyPilot(n,p,v.model,ctx,contract,'prd-reg17-experimental-expansion'));
      const folder=join(work,'rc-'+n+'-2025'),artifacts=Object.fromEntries(outputs.map(o=>[o.file,stringify(o.artifact,{aliasDuplicateObjects:false,lineWidth:0})]));
      for(const [file,bytes] of Object.entries(artifacts))save(join(folder,file),bytes,generate);
      same(readdirSync(join(folder,'models')),Object.keys(artifacts).map(p=>p.slice(7)));
      const report={schemaVersion:'regulatory-expansion-report/v1',sourcePin,priorPin:parentPin,resolution:n,
        models:outputs.length,syntheticCases:outputs.reduce((s,o)=>s+o.results.length,0),
        historicalModelCases:svc.testModel(v.model).tests.length,priorModelCount:priorIds.size,
        reviewStatus:'pending',strictGate:'blocked',operationalEvidence:'not-collected',
        coverage,results:outputs.map(o=>({candidateId:o.artifact.spec.sourceCandidate,target:o.artifact.spec.target,results:o.results}))};
      save(join(folder,'report.json'),json(report),generate);
      const lock={schemaVersion:'regulatory-expansion-lock/v1',sourcePin,priorPin:parentPin,resolution:n,pilotsSha256:hash(readFileSync(pilotPath)),
        selectionSha256:hash(readFileSync(selectionPath)),reportSha256:hash(json(report)),artifacts:Object.fromEntries(Object.entries(artifacts).map(([p,b])=>[p,hash(b)]))};
      save(join(folder,'projection-lock.json'),json(lock),generate);
      const {rows,...summary}=coverage;
      return {resolution:n,models:report.models,syntheticCases:report.syntheticCases,historicalModelCases:report.historicalModelCases,priorModelCount:report.priorModelCount,...summary,strictGate:report.strictGate};
    })};
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export const evaluateExpansion=(file,snapshot)=>evaluateRegistered(file,snapshot,work);
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,repo,snapshot]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(repo)));
  else if(mode==='--generate'&&repo)console.log(json(check(repo,true)));
  else if(mode==='--evaluate'&&repo&&snapshot)console.log(json(evaluateExpansion(repo,snapshot)));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --evaluate REGISTERED_YAML SNAPSHOT_JSON');
}
