import { parseArgs } from 'node:util';
import { inspectModule,root } from './gates.mjs';
import { verifySources } from './verify-sources.mjs';
import { verifyEvidence } from './evidence.mjs';
import { services } from '../../dist/bootstrap.js';

function run(){
  const {values}=parseArgs({options:{lexflow:{type:'string'},navigator:{type:'string'},evidence:{type:'string'},'require-compliance':{type:'boolean'}}});
  const report={schemaVersion:'regulatory-gate-report/v1',executedAt:new Date().toISOString(),scope:'Model inventory, traceability, decision-model execution and optional submitted evidence integrity; never regulatory approval.',modules:[],failures:[],externalSources:'not-checked',operationalEvidence:'not-collected',submittedExecutionGate:'not-collected',strictCompliance:'blocked'};
  for(const n of [16,17]){
    try{report.modules.push(inspectModule(n));}
    catch(e){report.failures.push({gate:'projection',resolution:n,message:e.message});}
  }
  if(values.lexflow||values.navigator){
    try{report.externalSourceChecks=verifySources(values.lexflow,values.navigator);report.externalSources='verified-by-regeneration';}
    catch(e){report.externalSources='failed';report.failures.push({gate:'external-source',message:e.message});}
  }
  if(values.evidence){
    try{
      const records=verifyEvidence(values.evidence,new Map([16,17].map(n=>[n,services(root(n)).load()])));
      report.operationalEvidence='submitted-integrity-checked-producer-not-attested';
      report.submittedEvidence=records;
      report.submittedExecutionGate=records.some(r=>r.outcome==='failed')?'reported-failure':records.some(r=>r.outcome==='inconclusive')?'inconclusive':'reported-pass-not-attested';
      if(report.submittedExecutionGate==='reported-failure')report.failures.push({gate:'submitted-execution',message:'One or more submitted test records report failure; producer authenticity has not been verified.'});
      for(const m of report.modules){
        const rows=records.filter(r=>r.resolution===m.resolution);m.operationalEvidence={status:rows.length?'submitted-integrity-checked':'not-collected',count:rows.length,countsByOutcome:Object.fromEntries(['passed','failed','inconclusive'].map(o=>[o,rows.filter(r=>r.outcome===o).length]))};
        for(const req of m.requirements){const matches=rows.filter(r=>r.subjectRef===req.id);if(matches.length)req.operationalEvidence=matches.map(r=>({testId:r.testId,runId:r.runId,outcome:r.outcome,resultSha256:r.resultSha256,producerAuthenticity:r.producerAuthenticity}));}
      }
    }catch(e){report.operationalEvidence='invalid-submission';report.submittedExecutionGate='invalid-submission';report.failures.push({gate:'evidence-integrity',message:e.message});}
  }
  report.modelGate=report.failures.some(f=>f.gate==='projection'||f.gate==='external-source')?'failed':'passed';
  report.overallGate=report.failures.length?'failed':'passed-model-only';
  console.log(JSON.stringify(report,null,2));
  return report.failures.length?1:values['require-compliance']?2:0;
}
try{process.exitCode=run();}catch(e){console.error(e.message);process.exitCode=1;}
