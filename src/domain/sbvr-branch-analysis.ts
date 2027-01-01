import { sortedJson } from './model.js';
export type LocalBinding={variable:string;conceptRef:string};
export type LocalExpression=
  | {op:'fact';factRef:string;bindings:Record<string,string>}
  | {op:'all'|'any';operands:LocalExpression[]}
  | {op:'not';operand:LocalExpression}
  | {op:'implies';antecedent:LocalExpression;consequent:LocalExpression}
  | {op:'forall'|'exists';variable:string;conceptRef:string;body:LocalExpression}
  | {op:'elapsedDays';constraintRef:string;start:{eventRef:string;bindings:Record<string,string>};end:{eventRef:string;bindings:Record<string,string>}};
export interface LocalBranch {bind:LocalBinding[];when?:LocalExpression;unless?:LocalExpression;assertion:LocalExpression}
type NormalExpr=LocalExpression;
const MAX_ATOMS=12;
function normalize(e:LocalExpression,scope:Map<string,string>,depth:number):NormalExpr{
  switch(e.op){
    case 'fact':return {op:'fact',factRef:e.factRef,bindings:Object.fromEntries(Object.entries(e.bindings).map(([r,v])=>[r,scope.get(v)??'free:'+v]))};
    case 'elapsedDays':{
      const normalizeEvent=(v:typeof e.start)=>({eventRef:v.eventRef,bindings:Object.fromEntries(Object.entries(v.bindings).map(([r,x])=>[r,scope.get(x)??'free:'+x]))});
      return {op:'elapsedDays',constraintRef:e.constraintRef,start:normalizeEvent(e.start),end:normalizeEvent(e.end)};
    }
    case 'not':return {op:'not',operand:normalize(e.operand,scope,depth)};
    case 'all':case 'any':return {op:e.op,operands:e.operands.map(x=>normalize(x,scope,depth)).sort((a,b)=>sortedJson(a)<sortedJson(b)?-1:sortedJson(a)>sortedJson(b)?1:0)};
    case 'implies':return {op:'implies',antecedent:normalize(e.antecedent,scope,depth),consequent:normalize(e.consequent,scope,depth)};
    case 'forall':case 'exists':{
      const local=new Map(scope),v='q'+depth;local.set(e.variable,v);
      return {op:e.op,variable:v,conceptRef:e.conceptRef,body:normalize(e.body,local,depth+1)};
    }
  }
}
export function normalizeLocalBranch(b:LocalBranch){
  const scope=new Map(b.bind.map((x,i)=>[x.variable,'v'+i]));
  return {bind:b.bind.map((x,i)=>({variable:'v'+i,conceptRef:x.conceptRef})),
    ...(b.when?{when:normalize(b.when,scope,0)}:{}),...(b.unless?{unless:normalize(b.unless,scope,0)}:{}),assertion:normalize(b.assertion,scope,0)};
}
function collect(e:NormalExpr|undefined,atoms:Set<string>):boolean{
  if(!e)return true;
  switch(e.op){
    case 'fact':atoms.add(sortedJson(e));return true;
    case 'not':return collect(e.operand,atoms);
    case 'all':case 'any':return e.operands.map(x=>collect(x,atoms)).every(Boolean);
    case 'implies':{const a=collect(e.antecedent,atoms),b=collect(e.consequent,atoms);return a&&b;}
    case 'forall':case 'exists':case 'elapsedDays':return false;
  }
}
function evalBool(e:NormalExpr,values:Map<string,boolean>):boolean{
  switch(e.op){
    case 'fact':return values.get(sortedJson(e))!;
    case 'not':return !evalBool(e.operand,values);
    case 'all':return e.operands.every(x=>evalBool(x,values));
    case 'any':return e.operands.some(x=>evalBool(x,values));
    case 'implies':return !evalBool(e.antecedent,values)||evalBool(e.consequent,values);
    case 'forall':case 'exists':case 'elapsedDays':throw new Error('Non-propositional expressions must not be reduced to propositional truth.');
  }
}
type Scope='possible-abstraction'|'impossible-abstraction'|'inconclusive';
type Assertion='contingent-abstraction'|'tautology-abstraction'|'contradiction-abstraction'|'inconclusive'|'not-analyzed';
export interface BranchAnalysis {scope:Scope;assertion:Assertion;scopeAtoms:number;totalAtoms:number;reason?:'quantified-scope'|'quantified-assertion'|'temporal-assertion'|'atom-limit';claim:'propositional-abstraction-only'}
/** Static, per-branch analysis over Boolean completions; never a factual or deontic evaluation. */
export function analyzeLocalBranch(branch:LocalBranch):BranchAnalysis{
  const b=normalizeLocalBranch(branch),scopeAtoms=new Set<string>(),scopeKnownWhen=collect(b.when,scopeAtoms),scopeKnownUnless=collect(b.unless,scopeAtoms);
  const total=new Set(scopeAtoms),assertionKnown=collect(b.assertion,total);
  const common={scopeAtoms:scopeAtoms.size,totalAtoms:total.size,claim:'propositional-abstraction-only' as const};
  if(!scopeKnownWhen||!scopeKnownUnless)return {...common,scope:'inconclusive',assertion:'inconclusive',reason:'quantified-scope'};
  if(scopeAtoms.size>MAX_ATOMS)return {...common,scope:'inconclusive',assertion:'inconclusive',reason:'atom-limit'};
  const evaluable=assertionKnown&&total.size<=MAX_ATOMS,universe=[...(evaluable?total:scopeAtoms)],count=2**universe.length;
  let applicable=0,yes=0,no=0;
  for(let i=0;i<count;i++){
    const values=new Map(universe.map((key,j)=>[key,!!(i&(1<<j))]));
    if(b.when&&!evalBool(b.when,values)||b.unless&&evalBool(b.unless,values))continue;
    applicable++;
    if(evaluable){if(evalBool(b.assertion,values))yes++;else no++;}
  }
  if(!applicable)return {...common,scope:'impossible-abstraction',assertion:'not-analyzed'};
  if(!evaluable)return {...common,scope:'possible-abstraction',assertion:'inconclusive',reason:assertionKnown?'atom-limit':b.assertion.op==='elapsedDays'?'temporal-assertion':'quantified-assertion'};
  return {...common,scope:'possible-abstraction',assertion:yes&&no?'contingent-abstraction':yes?'tautology-abstraction':'contradiction-abstraction'};
}
/** Supported structural lift: flat forall prefix, trailing exists absent from guards. */
export function liftChildFormula(f:{quantifiers:{kind:'forall'|'exists';variable:string;conceptRef:string}[];assertion:LocalExpression;when?:LocalExpression;unless?:LocalExpression}):LocalBranch|undefined{
  const bind:LocalBinding[]=[],local:LocalBinding[]=[];
  for(const q of f.quantifiers){
    if(q.kind==='forall'){if(local.length)return undefined;bind.push({variable:q.variable,conceptRef:q.conceptRef});}
    else local.push({variable:q.variable,conceptRef:q.conceptRef});
  }
  if(!bind.length)return undefined;
  function references(e:LocalExpression|undefined,v:string):boolean{
    if(!e)return false;
    switch(e.op){
      case 'fact':return Object.values(e.bindings).includes(v);
      case 'elapsedDays':return Object.values(e.start.bindings).includes(v)||Object.values(e.end.bindings).includes(v);
      case 'not':return references(e.operand,v);
      case 'all':case 'any':return e.operands.some(x=>references(x,v));
      case 'implies':return references(e.antecedent,v)||references(e.consequent,v);
      case 'forall':case 'exists':return references(e.body,v);
    }
  }
  if(local.some(x=>references(f.when,x.variable)||references(f.unless,x.variable)))return undefined;
  let assertion=f.assertion;
  for(const q of [...local].reverse())assertion={op:'exists',variable:q.variable,conceptRef:q.conceptRef,body:assertion};
  return {bind,...(f.when?{when:f.when}:{}),...(f.unless?{unless:f.unless}:{}),assertion};
}
