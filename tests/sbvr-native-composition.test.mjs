import {test,after} from 'node:test';import assert from 'node:assert/strict';
import {mkdtempSync,readFileSync,rmSync,readdirSync} from 'node:fs';
import {join,resolve} from 'node:path';import {tmpdir} from 'node:os';
import {parse,stringify} from 'yaml';
import {analyzeLocalBranch,normalizeLocalBranch,liftChildFormula} from '../dist/domain/sbvr-branch-analysis.js';
import {services} from '../dist/bootstrap.js';
import {materialize as reg14} from '../examples/regulatory-coverage-complete/project.mjs';
import {check} from '../examples/regulatory-native-composition/project.mjs';
const atom=(fact,v='x')=>({op:'fact',factRef:fact,bindings:{role:v}}),not=operand=>({op:'not',operand}),all=(...operands)=>({op:'all',operands});
const branch=(assertion=atom('F'))=>({bind:[{variable:'x',conceptRef:'TERM-A'}],assertion});
test('REG20 local propositional analysis: guard and exception independent; no vacuity becomes approval',()=>{
  const m=branch(atom('F'));
  assert.equal(analyzeLocalBranch({...m,when:atom('G'),unless:atom('G')}).scope,'impossible-abstraction');
  const possible=analyzeLocalBranch({...m,when:atom('G'),unless:atom('H')});
  assert.equal(possible.scope,'possible-abstraction');assert.equal(possible.assertion,'contingent-abstraction');
  assert.equal(analyzeLocalBranch({...m,when:atom('F')}).assertion,'tautology-abstraction');
  assert.equal(analyzeLocalBranch({...m,when:not(atom('F'))}).assertion,'contradiction-abstraction');
  assert.equal(analyzeLocalBranch({...m,when:all(atom('G'),not(atom('G')))}).assertion,'not-analyzed');
  assert.equal(possible.claim,'propositional-abstraction-only');
});
test('REG20 nested quantifiers are not flattened; bound at 12 atoms',()=>{
  const exists={op:'exists',variable:'p',conceptRef:'TERM-P',body:atom('F','p')};
  const m=branch(exists);
  assert.deepEqual([analyzeLocalBranch(m).scope,analyzeLocalBranch(m).assertion,analyzeLocalBranch(m).reason],['possible-abstraction','inconclusive','quantified-assertion']);
  assert.equal(analyzeLocalBranch({...m,when:exists}).reason,'quantified-scope');
  const many=all(...Array.from({length:13},(_,i)=>atom('F'+i)));
  assert.equal(analyzeLocalBranch({...branch(),when:many}).reason,'atom-limit');
  assert.equal(analyzeLocalBranch(branch(many)).scope,'possible-abstraction');
  assert.equal(analyzeLocalBranch(branch(many)).assertion,'inconclusive');
});
test('REG20 branch alpha-normalization preserves types, lexical scope and quantifier order',()=>{
  const a={...branch({op:'exists',variable:'p',conceptRef:'TERM-P',body:all(atom('F','p'),atom('G','x'))})};
  const b={bind:[{variable:'y',conceptRef:'TERM-A'}],assertion:{op:'exists',variable:'q',conceptRef:'TERM-P',body:all(atom('G','y'),atom('F','q'))}};
  assert.deepEqual(normalizeLocalBranch(a),normalizeLocalBranch(b));
  assert.notDeepEqual(normalizeLocalBranch(a),normalizeLocalBranch({...b,bind:[{variable:'y',conceptRef:'TERM-B'}]}));
  assert.notDeepEqual(normalizeLocalBranch(a),normalizeLocalBranch({...b,assertion:{...b.assertion,op:'forall'}}));
  const q=[{kind:'forall',variable:'x',conceptRef:'TERM-A'},{kind:'exists',variable:'p',conceptRef:'TERM-P'}];
  assert.equal(liftChildFormula({quantifiers:q,assertion:atom('F','p'),when:atom('G','p')}),undefined);
  assert.equal(liftChildFormula({quantifiers:[...q,{kind:'forall',variable:'j',conceptRef:'TERM-A'}],assertion:atom('F','p')}),undefined);
  assert.ok(liftChildFormula({quantifiers:q,assertion:atom('F','p'),when:atom('G')}));
});
const root=resolve('examples/regulatory-native-composition');
const load=(p)=>JSON.parse(readFileSync(p,'utf8'));
const native=(n)=>{const folder=join(root,'rc-'+n+'-2025','formalizations');return parse(readFileSync(join(folder,readdirSync(folder)[0]),'utf8'));};
test('REG20 actual pinned compositions preserve 988 old digests and eight branch links; guard restored only on RC17 child',()=>{
  const r=check();assert.deepEqual(r.resolutions.map(x=>[x.priorArtifacts,x.added,x.branches,x.correctedGuards,x.reviewRecords,x.modelCases,x.strictGate]),[[714,1,6,0,0,766,'blocked'],[274,1,2,1,2,215,'blocked']]);
  const a=native(16),b=native(17),communication=b.spec.branches.find(x=>x.id==='B-COMUNICA');
  assert.equal(a.spec.branches[0].unless,undefined);assert.ok(a.spec.branches.slice(1,5).every(x=>x.unless));assert.ok(a.spec.branches[5].unless);
  assert.ok(communication.when.operands.some(e=>e.factRef==='FACT-RC17-F-EFETIVA-NOME'));
  assert.ok(load(join(root,'rc-17-2025/report.json')).composition.changes.every(x=>x.historicalCaseParity==='not-claimed'));
  assert.equal(communication.assertion.op,'exists');assert.ok(b.spec.questionRefs.includes('Q-RC17-A13'));assert.ok(b.spec.questionRefs.includes('Q-RC17-A08'));
});
const dir=mkdtempSync(join(tmpdir(),'reg20-test-'));after(()=>rmSync(dir,{recursive:true,force:true}));
const base=join(dir,'base');reg14(17,base);const svc=services(base),rform=native(17);
function compile(a){return svc.compile([...svc.workspace.productFiles(),{path:'product/formalizations/composition.yaml',text:stringify(a,{aliasDuplicateObjects:false})}]);}
function invalid(fn,code){const a=structuredClone(rform);fn(a);const m=compile(a);assert.ok(m.diagnostics.some(d=>d.code===code&&d.severity==='error'),JSON.stringify(m.diagnostics.filter(d=>d.severity==='error')));}
const mutations=[
 ['stale child',a=>a.spec.branches[1].sourceAnchor.digest='sha256:'+'0'.repeat(64),'RFORM_BRANCH_STALE_TARGET'],
 ['child source hash',a=>a.spec.branches[1].sourceAnchor.sourceTextSha256='0'.repeat(64),'RFORM_BRANCH_SOURCE'],
 ['parent fragment',a=>a.spec.branches[1].sourceAnchor.parentFragmentRef='art-8-caput','RFORM_BRANCH_SOURCE'],
 ['mixed catalog',a=>a.spec.branches[1].sourceAnchor.catalogSha256='0'.repeat(64),'RFORM_BRANCH_CATALOG'],
 ['child modality',a=>a.spec.branches[1].modality='permission','RFORM_MODALITY'],
 ['lost child guard',a=>a.spec.branches[1].when=a.spec.branches[1].when.operands[0],'RFORM_BRANCH_CHILD_FORMULA'],
 ['cross-branch variable',a=>a.spec.branches[0].assertion.bindings.instituicao='b','RFORM_BINDING_TYPE'],
 ['unanchored different fragment',a=>delete a.spec.branches[1].sourceAnchor,'RFORM_BRANCH_SOURCE'],
 ['duplicate child',a=>a.spec.branches[1].sourceAnchor=a.spec.branches[0].sourceAnchor,'RFORM_BRANCH_ANCHOR'],
 ['lost child question',a=>a.spec.questionRefs=a.spec.questionRefs.filter(x=>x!=='Q-RC17-A08'),'RFORM_QUESTION_SCOPE'],
 ['lost child limitation',a=>a.spec.limitations=[],'SCHEMA_INVALID']
];
for(const [label,fn,code] of mutations)test('REG20 rejects '+label,()=>invalid(fn,code));
test('REG20 native reports scoped inconclusive and strict pending, never computes legal or factual truth',()=>{
  const m=compile(rform);assert.ok(!m.diagnostics.some(d=>d.severity==='error'));
  assert.ok(m.diagnostics.some(d=>d.code==='RFORM_BRANCH_ANALYSIS_INCONCLUSIVE'&&d.message.includes('B-COMUNICA')));
  assert.ok(m.diagnostics.some(d=>d.code==='RFORM_PENDING'));assert.throws(()=>svc.assertValid(m,true));
});
test('REG20 impossible branch warning does not flatten or taint a separate branch',()=>{
  const a=structuredClone(rform),original=svc.validate(false).model.artifacts.find(x=>x.artifact.metadata.id===a.spec.target.ref).artifact.spec;
  // Synthetic negative model only: use same-target anchors to exercise conservative diagnostics.
  for(const b of a.spec.branches){delete b.sourceAnchor;b.sourceFragmentRef=a.spec.sourceIdentity.sourceLocator.split('#')[1];}
  a.spec.questionRefs=original.review.questionRefs;
  const b=a.spec.branches[0],guard=structuredClone(b.when);b.when=all(guard,not(structuredClone(guard)));
  const m=compile(a);
  assert.ok(!m.diagnostics.some(d=>d.severity==='error'));
  const warnings=m.diagnostics.filter(d=>d.code==='RFORM_BRANCH_SCOPE_IMPOSSIBLE');
  assert.equal(warnings.length,1);assert.ok(warnings[0].message.includes(b.id));
  assert.ok(m.diagnostics.some(d=>d.code==='RFORM_PENDING'));
});
