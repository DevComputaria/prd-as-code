import {test,after} from 'node:test';import assert from 'node:assert/strict';
import {readFileSync,mkdtempSync,rmSync} from 'node:fs';
import {join,resolve} from 'node:path';import {tmpdir} from 'node:os';import {spawnSync} from 'node:child_process';
import {check,materialize,reexecutePrevious} from '../examples/regulatory-native-pilot-completion/project.mjs';
import {observeCandidate,describeObservation} from '../dist/domain/sbvr-native-observation.js';
const root=resolve('examples/regulatory-native-pilot-completion'),dir=mkdtempSync(join(tmpdir(),'reg23-tests-'));after(()=>rmSync(dir,{recursive:true,force:true}));
const report=n=>JSON.parse(readFileSync(join(root,'rc-'+n+'-2025','report.json'),'utf8'));
test('REG23 closes exact pilot set: 17 native candidates, 80 historical parity + 8 fresh corrected cases',()=>{
  const r=check();assert.deepEqual(r.resolutions.map(x=>[x.priorRform,x.addedRform,x.totalRform,x.newPriorCases,x.previousReexecuted,x.totalCasesNative,x.historicalExperimentalCases,x.historicalParityCases,x.historicalCasesNotClaimedParity,x.newCorrectedCases,x.observations,x.expectedRejections,x.preservedArtifacts,x.reviewRecords,x.historicalDecisionCases,x.strictGate]),[
    [4,5,9,25,20,45,45,45,0,0,95,1,716,0,766,'blocked'],
    [4,4,8,20,23,43,40,35,5,8,51,0,276,2,215,'blocked']
  ]);
  assert.equal(r.resolutions.reduce((s,x)=>s+x.totalRform,0),17);
  assert.equal(r.resolutions.reduce((s,x)=>s+x.totalCasesNative,0),88);
});
test('REG23 native RC17 retains positive evidence-of-absence vocabulary and questions; neither silence nor a case is legal approval',()=>{
  const base=join(dir,'rc17'),{service,model}=materialize(17,base),r=report(17);
  for(const id of ['RC17-art-3-caput-base','RC17-art-5-caput-base']){
    const c=r.candidates.find(x=>x.candidateId===id),a=model.artifacts.find(x=>x.artifact.metadata.id===c.formalization.ref);
    assert.equal(a.artifact.metadata.status,'draft');assert.ok(a.artifact.spec.questionRefs.length>0);
    const desc=describeObservation(model,c.formalization.ref);
    assert.ok(Object.keys(desc.predicates).includes('FACT-RC17-F-SEM-AUSENCIA-AUTORIZACAO-ESPECIFICA-COMPROVADA'));
    const missing=c.cases.find(x=>x.id==='SEM_PROVA_AUSENCIA'),result=observeCandidate(model,c.formalization.ref,missing.input);
    assert.deepEqual(result.observations,missing.expected.observations);assert.equal(result.strictGate,'blocked');assert.equal(result.claim,'synthetic-factual-observation-only');
    assert.ok(result.observations.some(x=>x.assertion==='U'));
  }
  assert.equal(model.artifacts.filter(a=>a.artifact.kind==='RuleFormalization').length,8);
  const old=reexecutePrevious(17,model);assert.equal(old.total,23);assert.equal(old.corrected,8);
  const cli=resolve('dist/interfaces/cli/main.js'),c=r.candidates.find(x=>x.candidateId==='RC17-art-9-par-2-inc-I-base');
  const cmd=(...args)=>spawnSync(process.execPath,[cli,'-C',base,'--json',...args],{encoding:'utf8'});
  const x=cmd('observe',c.formalization.ref,'--snapshot',join(root,'rc-17-2025',c.examplePath));assert.equal(x.status,0,x.stderr);
  assert.deepEqual(JSON.parse(x.stdout).observations,c.cases[0].expected.observations);
  assert.equal(cmd('validate','--strict').status,1);assert.equal(service.load().baseline,model.baseline);
});
