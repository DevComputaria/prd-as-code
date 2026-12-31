import assert from 'node:assert/strict';
import { readFileSync, realpathSync, statSync } from 'node:fs';
import { join, relative, isAbsolute, sep } from 'node:path';
import { hash } from './gates.mjs';
const nonempty=x=>typeof x==='string'&&x.trim().length>0;
const exact=(object,keys,label)=>{assert.ok(object&&typeof object==='object'&&!Array.isArray(object),label);assert.deepEqual(Object.keys(object).sort(),keys.slice().sort(),label+' fields');};
const unique=(xs,label)=>assert.equal(new Set(xs).size,xs.length,label);
function safeResult(root,path){
  assert.ok(nonempty(path)&&!isAbsolute(path)&&!path.includes('\\')&&path.split('/').every(x=>x&&x!=='.'&&x!=='..'),'Unsafe evidence result path');
  const full=realpathSync(join(root,path)),rel=relative(root,full);
  assert.ok(rel&&!rel.startsWith('..'+sep)&&rel!=='..'&&!isAbsolute(rel)&&statSync(full).isFile(),'Evidence result escapes package');
  return readFileSync(full);
}
/** Integrity/identity checks of submitted execution records, not attestation or compliance. */
export function verifyEvidence(directory,models){
  const root=realpathSync(directory), manifest=JSON.parse(safeResult(root,'evidence.json'));
  exact(manifest,['schemaVersion','records'],'Evidence manifest');
  assert.equal(manifest.schemaVersion,'regulatory-evidence-submission/v1');assert.ok(Array.isArray(manifest.records)&&manifest.records.length,'No results submitted');
  const records=[];
  for(const r of manifest.records){
    exact(r,['resolution','subjectRef','subjectDigest','sourceCommit','producer','runId','testId','executedAt','outcome','resultFile','resultSha256'],'Evidence record');
    assert.ok([16,17].includes(r.resolution));
    const model=models.get(r.resolution);assert.ok(model,'Missing product model');
    const subject=model.artifacts.find(a=>a.artifact.metadata.id===r.subjectRef);
    assert.ok(subject&&['BusinessRule','Requirement'].includes(subject.artifact.kind),'Unknown or ineligible evidence subject');
    assert.equal(r.subjectDigest,subject.digest,'Evidence subject digest is stale');
    assert.match(r.sourceCommit,/^[0-9a-f]{40}$/);
    for(const field of ['producer','runId','testId'])assert.ok(nonempty(r[field]),'Missing evidence '+field);
    const date=new Date(r.executedAt);assert.ok(typeof r.executedAt==='string'&&Number.isFinite(date.valueOf())&&date.toISOString()===r.executedAt,'Timestamp must be canonical UTC ISO');
    assert.ok(['passed','failed','inconclusive'].includes(r.outcome));
    const bytes=safeResult(root,r.resultFile);assert.equal(hash(bytes),r.resultSha256,'Evidence result digest mismatch');
    const result=JSON.parse(bytes);
    const {resultFile,resultSha256,...declared}=r;
    exact(result,['schemaVersion',...Object.keys(declared),'observation'],'Test result');
    assert.equal(result.schemaVersion,'regulatory-test-result/v1');
    for(const [key,value] of Object.entries(declared))assert.equal(result[key],value,'Result/manifest mismatch: '+key);
    assert.ok(nonempty(result.observation),'Missing execution observation');
    records.push({...r,observation:result.observation,integrity:'verified',producerAuthenticity:'not-verified',legalReview:'not-assessed'});
  }
  unique(records.map(r=>[r.resolution,r.subjectRef,r.producer,r.runId,r.testId].join('\0')),'Duplicate execution record');
  return records;
}
