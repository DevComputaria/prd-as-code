import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,readdirSync,writeFileSync,mkdtempSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve} from 'node:path';
import {parse} from 'yaml';
import {check,selectCoverage,evaluateExpansion} from '../examples/regulatory-expansion/project.mjs';
const root=resolve('examples/regulatory-expansion');
const load=p=>JSON.parse(readFileSync(p,'utf8'));
const context=n=>{
  const matrix=new Map(load(resolve('examples/regulatory-structural-review','rc-'+n+'-2025','residual-matrix.json')).map(x=>[x.candidateId,x]));
  const previous=new Set(load(resolve('examples/regulatory-experimental','rc'+n+'-pilots.json')).map(x=>x.candidateId));
  return [matrix,previous,load(join(root,'rc'+n+'-pilots.json')),load(join(root,'rc'+n+'-selection.json'))];
};
test('REG17 curated coverage links to profile workstream without counting unrelated pilots or promoting native partials',()=>{
  const report=check();
  assert.deepEqual(report.resolutions.map(x=>[x.eligible,x.priorExperimental,x.residualNativePartial,x.historicalModelCases]),[[84,3,126,766],[10,0,33,215]]);
  for(const x of report.resolutions){
    assert.equal(x.models,x.newExperimental);assert.equal(x.syntheticCases,x.models*5);
    assert.equal(x.priorExperimental+x.newExperimental+x.deferredAfterSelectionReview+x.notSelectedThisBatch,x.eligible);
    assert.equal(x.strictGate,'blocked');
  }
});
test('REG17 coverage rejects duplicate, prior-pilot, unsupported candidate and empty review rationale',()=>{
  const [matrix,prior,pilots,selection]=context(16);
  for(const mutated of [
    {...selection,selected:[...selection.selected,selection.selected[0]]},
    {...selection,selected:[...selection.selected,{...selection.selected[0],candidateId:[...prior][0]}]},
    {...selection,selected:[...selection.selected,{...selection.selected[0],candidateId:'RC16-nonexistent'}]},
    {...selection,selected:selection.selected.map((x,i)=>i===0?{...x,improvement:''}:x)},
    {...selection,deferred:[...selection.deferred,{candidateId:selection.selected[0].candidateId,reason:'duplicate'}]}
  ]) assert.throws(()=>selectCoverage(16,matrix,prior,pilots,mutated));
});
test('REG17 source-linked YAML evaluates only as a draft factual observation, old pilot path rejected',()=>{
  const tmp=mkdtempSync(join(tmpdir(),'reg17-eval-'));
  try{
    for(const n of [16,17]){
      const files=readdirSync(join(root,'rc-'+n+'-2025','models'));
      const p=join('rc-'+n+'-2025','models',files[0]),a=parse(readFileSync(join(root,p),'utf8'));
      assert.equal(a.metadata.status,'draft');assert.equal(a.spec.strictGate,'blocked');assert.equal(a.spec.reviewStatus,'pending');
      assert.ok(files[0].startsWith('br-bcb-cmn-rc-2025-'+String(n).padStart(3,'0')+'--'));
      const c=a.spec.cases.find(c=>!c.expectedError),snapshot=join(tmp,'snapshot.json');
      writeFileSync(snapshot,JSON.stringify({domains:c.domains,facts:c.facts,events:c.events}));
      const r=evaluateExpansion(p,snapshot);assert.deepEqual(r.result.observations,c.expected);
      assert.equal(r.result.claim,'synthetic-factual-observation-only');assert.equal(r.result.strictGate,'blocked');
      const old=readdirSync(resolve(root,'../regulatory-experimental','rc-'+n+'-2025','models'))[0];
      assert.throws(()=>evaluateExpansion(join('../regulatory-experimental','rc-'+n+'-2025','models',old),snapshot),/registered/);
    }
  }finally{rmSync(tmp,{recursive:true,force:true});}
});
