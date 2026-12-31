import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync,readdirSync } from 'node:fs';
import { resolve } from 'node:path';
import { createCompiler } from '../dist/compiler/compile.js';
const schemaDir=resolve('framework/schemas');
const compiler=createCompiler(Object.fromEntries(readdirSync(schemaDir).filter(f=>/^[A-Z].*\.schema\.json$/.test(f)).map(f=>[f.replace('.schema.json',''),JSON.parse(readFileSync(resolve(schemaDir,f),'utf8'))])));
const make=(kind,id,spec,status='draft')=>({apiVersion:'prd.devcomputaria/v1alpha1',kind,metadata:{id,title:id,status},spec});
const term=(id)=>make('Term',id,{profile:'sbvr-typed/v2',definition:id,designations:[id]});
const fact=(id,roles)=>make('FactType',id,{profile:'sbvr-typed/v2',reading:id,roles});
const A=term('TERM-A'),B=term('TERM-B'),F=fact('FACT-REL',[{name:'actor',conceptRef:'TERM-A'},{name:'object',conceptRef:'TERM-B'}]);
const atom={op:'fact',factRef:'FACT-REL',bindings:{actor:'a',object:'b'}};
const quantifiers=[{kind:'forall',variable:'a',conceptRef:'TERM-A'},{kind:'exists',variable:'b',conceptRef:'TERM-B'}];
function rule(over={},form={},id='BR-TYPED',review={status:'pending',completeness:'structured-draft',limitations:[],questionRefs:[]}) {
 return make('BusinessRule',id,{profile:'sbvr-typed/v2',statement:'The actor relates to an object.',modality:'obligation',review,applicability:{conditionText:null,conditionRefs:[],exceptionRefs:[]},temporal:[],formulation:{modality:'obligation',quantifiers,assertion:atom,...form},...over});
}
const compile=(...rules)=>compiler.compile([A,B,F,...rules].map(a=>({path:a.metadata.id+'.yaml',text:JSON.stringify(a)})));
const has=(m,c,s)=>m.diagnostics.some(d=>d.code===c&&(!s||d.severity===s));
const reviewed={status:'reviewed',completeness:'structured-draft',limitations:[],questionRefs:[],reviewedBy:'reviewer-fixture'};

test('multiple typed roles and ordered universal/existential variables create graph edges; pending is non-strict only',()=>{
 const m=compile(rule());
 assert.equal(m.diagnostics.filter(d=>d.severity==='error').length,0);
 assert(has(m,'SBVR_REVIEW_PENDING','unsupported'));
 assert(m.edges.some(e=>e.from==='BR-TYPED'&&e.to==='FACT-REL'&&e.relation==='uses-fact'));
 assert(m.edges.some(e=>e.from==='BR-TYPED'&&e.to==='TERM-A'&&e.relation==='quantifies'));
});
test('bad role type and unbound variable fail',()=>{
 assert(has(compile(rule({}, {assertion:{...atom,bindings:{actor:'b',object:'a'}}})),'BINDING_TYPE','error'));
 assert(has(compile(rule({}, {assertion:{...atom,bindings:{actor:'a',object:'z'}}})),'SBVR_UNBOUND_VARIABLE','error'));
});
test('missing or extra bindings, duplicate variables and unused variables fail closed',()=>{
 assert(has(compile(rule({}, {assertion:{...atom,bindings:{actor:'a'}}})),'SBVR_ROLE_BINDINGS'));
 assert(has(compile(rule({}, {assertion:{...atom,bindings:{actor:'a',object:'b',extra:'b'}}})),'SBVR_ROLE_BINDINGS'));
 assert(has(compile(rule({}, {quantifiers:[...quantifiers,quantifiers[0]]})),'SBVR_DUPLICATE_VARIABLE'));
 assert(has(compile(rule({}, {quantifiers:[...quantifiers,{kind:'forall',variable:'c',conceptRef:'TERM-B'}]})),'SBVR_UNUSED_VARIABLE'));
});
test('when/unless and compound operators are traversed; guards are type checked',()=>{
 const m=compile(rule({applicability:{conditionText:'condition',conditionRefs:['art-1-inc-I'],exceptionRefs:['art-1-par-1']}},{when:{op:'not',operand:atom},unless:{...atom,bindings:{actor:'b',object:'a'}}}));
 assert(has(m,'BINDING_TYPE'));
 const ok=compile(rule({}, {assertion:{op:'implies',antecedent:atom,consequent:{op:'any',operands:[atom,{op:'not',operand:atom}]}}}));
 assert(!ok.diagnostics.some(d=>d.severity==='error'));
});
test('unformalized source conditions/exceptions and partial candidates are not strict-approved',()=>{
 const m=compile(rule({applicability:{conditionText:'regulatory guard',conditionRefs:['art-1'],exceptionRefs:['art-2']}},{},'BR-TYPED',{...reviewed,status:'pending',completeness:'partial',limitations:['not formalized']}));
 assert(has(m,'SBVR_CONDITION_UNFORMALIZED','unsupported'));assert(has(m,'SBVR_EXCEPTION_UNFORMALIZED','unsupported'));assert(has(m,'SBVR_PARTIAL_FORMULATION','unsupported'));
});
test('no formulation and promotion of unreviewed rules fail closed',()=>{
 const r=rule({review:{status:'pending',completeness:'review-required',limitations:['missing'],questionRefs:[]},formulation:undefined});
 assert(has(compile(r),'NARRATIVE_RULE','unsupported'));
 r.metadata.status='active';
 assert(has(compile(r),'SBVR_UNREVIEWED_ACTIVE','error'));
});
test('reviewed declaration cannot retain limitations or have absent reviewer',()=>{
 assert(has(compile(rule({}, {},'BR-TYPED',{...reviewed,reviewedBy:undefined})),'SBVR_INVALID_REVIEW'));
 assert(has(compile(rule({}, {},'BR-TYPED',{...reviewed,limitations:['open']})),'SBVR_INVALID_REVIEW'));
});
test('explicit blocking question and modality mismatch are diagnosed',()=>{
 const q=make('OpenQuestion','Q-001',{profile:'product-core/v1',question:'unresolved',blocking:true});
 const r=rule({review:{...reviewed,questionRefs:['Q-001']}},{modality:'permission'});
 const m=compile(q,r);
 assert(has(m,'SBVR_BLOCKING_REVIEW'));assert(has(m,'SBVR_MODALITY_MISMATCH'));
});
test('abstract propositional contradiction is found without pretending theorem proof',()=>{
 const m=compile(rule({}, {assertion:{op:'all',operands:[atom,{op:'not',operand:atom}]}}));
 assert(has(m,'SBVR_CONTRADICTORY_BODY','error'));
 assert(has(compile(rule({}, {when:{op:'all',operands:[atom,{op:'not',operand:atom}]}})),'SBVR_UNREACHABLE_SCOPE'));
});
test('opposite modalities in exact alpha-equivalent scopes detected',()=>{
 const a=rule({}, {},'BR-ONE',reviewed);
 const b=rule({modality:'prohibition'},{modality:'prohibition',quantifiers:quantifiers.map(q=>({...q,variable:q.variable+'2'})),assertion:{...atom,bindings:{actor:'a2',object:'b2'}}},'BR-TWO',reviewed);
 assert(has(compile(a,b),'SBVR_MODAL_CONFLICT','error'));
 b.spec.review.status='pending';
 assert(has(compile(a,b),'SBVR_MODAL_CONFLICT','warning'));
});
test('different guard is not inferred to overlap; analysis bounded explicitly',()=>{
 const a=rule({}, {when:atom},'BR-ONE',reviewed),b=rule({modality:'prohibition'},{modality:'prohibition',when:{op:'not',operand:atom}},'BR-TWO',reviewed);
 assert(!has(compile(a,b),'SBVR_MODAL_CONFLICT'));
 const facts=Array.from({length:13},(_,i)=>fact('FACT-X'+i,F.spec.roles));
 const assertion={op:'all',operands:facts.map(f=>({...atom,factRef:f.metadata.id}))};
 assert(has(compile(...facts,rule({}, {assertion})),'SBVR_CONSISTENCY_INCONCLUSIVE','unsupported'));
});
test('versioned concept identity and explicit temporal markers',()=>{
 const sourceIdentity={system:'lexflow',identifier:'RC17-X',revision:'1'.repeat(40)};
 const tmp={relation:'minimum',amount:'P5Y',date:null,event:'contract extinguished',evidenceFragment:'art-21-inc-I-al-a',note:'draft interpretation'};
 assert(!compile(rule({sourceIdentity,temporal:[tmp]})).diagnostics.some(d=>d.severity==='error'));
 assert(has(compile(rule({temporal:[{...tmp,date:'2026-02-30'}]})),'SBVR_INVALID_DATE'));
 assert(has(compile(rule({temporal:[{...tmp,amount:'P0D'}]})),'SBVR_INVALID_DURATION'));
 assert(has(compile(rule({sourceIdentity}, {},'BR-ONE'),rule({sourceIdentity}, {},'BR-TWO')),'SBVR_DUPLICATE_SOURCE_IDENTITY'));
});
test('unknown AST operations and unversioned fields fail schema',()=>{
 assert(has(compile(rule({}, {assertion:{op:'mystery'}})),'SCHEMA_INVALID'));
 assert(has(compile(rule({unknownProperty:true})),'SCHEMA_INVALID'));
});
test('legacy v1 remains supported',()=>{
 const v1=make('BusinessRule','BR-V1',{profile:'sbvr-core/v1',statement:'old rule',formulation:{modality:'obligation',forEach:{variable:'a',conceptRef:'TERM-A'},assertion:{factRef:'FACT-ONE',bindings:{actor:'a'}}}});
 const unary=fact('FACT-ONE',[{name:'actor',conceptRef:'TERM-A'}]);
 assert.equal(compile(unary,v1).diagnostics.filter(d=>d.severity!=='warning').length,0);
});
