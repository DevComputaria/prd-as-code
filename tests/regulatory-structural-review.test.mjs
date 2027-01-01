import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,readdirSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {parse} from 'yaml';
import {check,verifyInput} from '../examples/regulatory-structural-review/project.mjs';
const work=resolve('examples/regulatory-structural-review'),read=f=>readFileSync(join(work,f));
test('REG15 cross-repo source, 3 structural records, 159 residual rows and 981 model cases',()=>{
  const r=check();
  assert.deepEqual(r.resolutions.map(x=>[x.structureRecords,x.partialReviewRecords,x.normativeRelations,x.questions,x.directRequirements,x.modelCases,x.nativeArtifactChanges,x.strict]),
    [[3,126,29,16,97,766,0,'blocked'],[0,33,24,13,44,215,0,'blocked']]);
  assert.equal(r.resolutions[1].reviewRecords,2);
});
test('REG15 input lock and matrices reject altered bytes',()=>{
  for(const n of [16,17]){
    const l=read('source/revision-lock.json'),s=read('source/rc'+n+'-structure-review.json');
    verifyInput(n,l,s);
    assert.throws(()=>verifyInput(n,Buffer.concat([l,Buffer.from('\n')]),s),/Hash mismatch/);
    const changed=JSON.parse(s);changed.residualMatrix[0].promotion='approved';
    assert.throws(()=>verifyInput(n,l,Buffer.from(JSON.stringify(changed))),/Hash mismatch/);
  }
});
test('REG15 YAML structural references preserve separate modalities and never execute',()=>{
  const d=join(work,'rc-16-2025','structure'),records=readdirSync(d).map(f=>parse(readFileSync(join(d,f),'utf8')));
  const by=new Map(records.map(r=>[r.spec.sourceRecord,r]));
  assert.equal(records.length,3);assert.ok(records.every(r=>r.spec.formula===null&&r.spec.executable===false&&r.spec.strictGate==='blocked'));
  assert.equal(by.get('RC16-art-2-caput-base').spec.representation,'normative-reference');
  assert.deepEqual(by.get('RC16-art-2-caput-base').spec.edges,[]);
  assert.deepEqual(by.get('RC16-art-19-caput-base').spec.edges.map(e=>e.targetModality),['prohibition','prohibition']);
  const edges=by.get('RC16-art-24-caput-base').spec.edges;
  assert.deepEqual(edges.map(e=>e.targetModality),['permission','permission','obligation']);
  assert.equal(edges.at(-1).relation,'procedural-precondition-reference');
  assert.ok(edges.every(e=>e.nonExecutable&&e.target.digest.startsWith('sha256:')));
});
test('REG15 residual rows point at native digests and separate direct requirement from historical context',()=>{
  for(const n of [16,17]){
    const rows=JSON.parse(read('rc-'+n+'-2025/residual-matrix.json'));
    assert.equal(rows.length,n===16?126:33);
    assert.ok(rows.every(r=>r.target.kind==='BusinessRule'&&r.target.digest.startsWith('sha256:')&&r.strictGate==='blocked'&&r.categoryActions.length));
    for(const r of rows){
      for(const d of r.directRequirements)assert.equal(d.target.kind,'Requirement');
      for(const c of r.legacyContextRequirements)assert.equal(c.relation,'context-only-not-equivalence');
    }
  }
});
