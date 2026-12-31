import type { Diagnostic, SourceArtifact } from '../domain/model.js';
import { sortedJson } from '../domain/model.js';

export type Modality = 'necessity' | 'obligation' | 'prohibition' | 'permission';
export type TypedExpression =
  | { op: 'fact'; factRef: string; bindings: Record<string, string> }
  | { op: 'all' | 'any'; operands: TypedExpression[] }
  | { op: 'not'; operand: TypedExpression }
  | { op: 'implies'; antecedent: TypedExpression; consequent: TypedExpression };
interface Quantifier { kind: 'forall' | 'exists'; variable: string; conceptRef: string }
interface TypedRule {
  profile: 'sbvr-typed/v2'; statement: string; modality: Modality;
  formulation?: { modality: Modality; quantifiers: Quantifier[]; assertion: TypedExpression; when?: TypedExpression; unless?: TypedExpression };
  review: { status: 'pending' | 'reviewed'; completeness: 'structured-draft' | 'partial' | 'review-required'; limitations: string[]; questionRefs: string[]; reviewedBy?: string };
  applicability: { conditionText: string | null; conditionRefs: string[]; exceptionRefs: string[] };
  temporal: { relation: string; amount: string | null; event: string; date: string | null; evidenceFragment: string; note: string }[];
  sourceIdentity?: { system: string; identifier: string; revision: string };
}
type Issue = (code: string, message: string, source?: SourceArtifact, severity?: Diagnostic['severity']) => void;
type Reference = (source: SourceArtifact, target: string, relation: string, kinds?: string[]) => void;
export interface TypedConflict { key: string; modality: Modality; id: string; source: SourceArtifact; reviewed: boolean }

const MAX_ATOMS = 12;

function factKey(e: Extract<TypedExpression, {op:'fact'}>, rename: Map<string,string>): string {
  return sortedJson({ factRef:e.factRef, bindings: Object.fromEntries(Object.entries(e.bindings).map(([role,v]) => [role, rename.get(v) ?? v])) });
}

// Propositional abstraction of the typed body, not a first-order or deontic solver.
function atoms(e: TypedExpression, values: Set<string>, rename: Map<string,string>): void {
  switch(e.op){
    case 'fact': values.add(factKey(e,rename)); break;
    case 'all': case 'any': e.operands.forEach(x=>atoms(x,values,rename)); break;
    case 'not': atoms(e.operand,values,rename); break;
    case 'implies': atoms(e.antecedent,values,rename); atoms(e.consequent,values,rename); break;
  }
}
function evaluate(e: TypedExpression, values: Map<string,boolean>, rename: Map<string,string>): boolean {
  switch(e.op){
    case 'fact': return values.get(factKey(e,rename))!;
    case 'all': return e.operands.every(x=>evaluate(x,values,rename));
    case 'any': return e.operands.some(x=>evaluate(x,values,rename));
    case 'not': return !evaluate(e.operand,values,rename);
    case 'implies': return !evaluate(e.antecedent,values,rename)||evaluate(e.consequent,values,rename);
  }
}
function canonicalExpr(e: TypedExpression, rename: Map<string,string>): string {
  switch(e.op){
    case 'fact':return factKey(e,rename);
    case 'not':return sortedJson({not:canonicalExpr(e.operand,rename)});
    case 'all': case 'any':return sortedJson({[e.op]:e.operands.map(x=>canonicalExpr(x,rename)).sort()});
    case 'implies':return sortedJson({implies:[canonicalExpr(e.antecedent,rename),canonicalExpr(e.consequent,rename)]});
  }
}
function analyzeBody(f: NonNullable<TypedRule['formulation']>, rename: Map<string,string>) {
  const keys=new Set<string>();
  for(const e of [f.assertion,f.when,f.unless])if(e)atoms(e,keys,rename);
  if(keys.size>MAX_ATOMS)return {status:'inconclusive' as const,atoms:keys.size};
  const list=[...keys];let applicable=0,yes=0,no=0;
  for(let mask=0;mask<(1<<list.length);mask++){
    const values=new Map(list.map((key,i)=>[key,Boolean(mask&(1<<i))]));
    if(f.when&&!evaluate(f.when,values,rename)||f.unless&&evaluate(f.unless,values,rename))continue;
    applicable++;
    if(evaluate(f.assertion,values,rename))yes++;else no++;
  }
  return {status:'analyzed' as const,atoms:keys.size,applicable,yes,no};
}
function validDate(s: string): boolean {
  const date=new Date(s+'T00:00:00Z');
  return !Number.isNaN(date.valueOf())&&date.toISOString().slice(0,10)===s;
}

export function inspectTypedRule(s: SourceArtifact, byId: Map<string,SourceArtifact>, issue: Issue, reference: Reference): TypedConflict|undefined {
  const spec=s.artifact.spec as unknown as TypedRule;
  const review=spec.review, f=spec.formulation;
  let sound=true;
  const bad=(code:string,message:string)=>{sound=false;issue(code,message,s);};
  const unsupported=(code:string,message:string)=>issue(code,message,s,'unsupported');
  for(const q of review.questionRefs){
    reference(s,q,'review-question',['OpenQuestion']);
    if(byId.get(q)?.artifact.spec.blocking===true)unsupported('SBVR_BLOCKING_REVIEW',`Blocking question ${q}.`);
  }
  if(new Set(review.questionRefs).size!==review.questionRefs.length)bad('SBVR_DUPLICATE_QUESTION','Question references must be unique.');
  if(review.status==='pending')unsupported('SBVR_REVIEW_PENDING','Typed semantic review is pending; no legal/compliance conclusion.');
  if(review.completeness!=='structured-draft')unsupported('SBVR_PARTIAL_FORMULATION',`Formulation is ${review.completeness}.`);
  if(review.status==='reviewed' && (!review.reviewedBy||review.limitations.length||review.completeness!=='structured-draft'||!f))bad('SBVR_INVALID_REVIEW','Reviewed model requires reviewer, structured formulation and no unresolved limitations.');
  if(s.artifact.metadata.status==='active' && (review.status!=='reviewed'||review.completeness!=='structured-draft'||review.questionRefs.some(q=>byId.get(q)?.artifact.spec.blocking===true)))bad('SBVR_UNREVIEWED_ACTIVE','Cannot mark a blocked or unreviewed typed rule active.');
  for(const t of spec.temporal){
    if(t.date!==null&&!validDate(t.date))bad('SBVR_INVALID_DATE',`Invalid calendar date ${t.date}.`);
    if(t.amount!==null){
      const m=/^P(?:(\d+)Y)?(?:(\d+)M)?(?:(\d+)D)?$/.exec(t.amount);
      if(!m||!m.slice(1).some(x=>x&&Number.isSafeInteger(Number(x))&&Number(x)>0)||
         m.slice(1).some(x=>x&&!Number.isSafeInteger(Number(x))))bad('SBVR_INVALID_DURATION',`Invalid positive calendar duration ${t.amount}.`);
    }
    if(['minimum','maximum','periodicity','extension'].includes(t.relation)&&!t.amount)bad('SBVR_TEMPORAL_AMOUNT','Relative temporal bound needs a duration.');
    if(t.relation==='deadline'&&!t.amount&&!t.date)unsupported('SBVR_TEMPORAL_UNRESOLVED','Deadline has neither date nor duration.');
  }
  if(!f){unsupported('NARRATIVE_RULE','Typed candidate has no logical formulation.');return;}
  if(spec.modality!==f.modality)bad('SBVR_MODALITY_MISMATCH','Rule and formulation modalities differ.');
  if(review.completeness==='review-required')bad('SBVR_INCONSISTENT_COMPLETENESS','Review-required candidate cannot claim a typed formulation; mark partial.');
  const bound=new Map<string,string>(), rename=new Map<string,string>(), used=new Set<string>();
  for(const [i,q] of f.quantifiers.entries()){
    if(bound.has(q.variable))bad('SBVR_DUPLICATE_VARIABLE',`Duplicate variable ${q.variable}.`);
    bound.set(q.variable,q.conceptRef);rename.set(q.variable,`v${i}`);
    reference(s,q.conceptRef,'quantifies',['Term']);
  }
  function expression(e: TypedExpression):void {
    switch(e.op){
      case 'fact': {
        reference(s,e.factRef,'uses-fact',['FactType']);
        const fact=byId.get(e.factRef);
        for(const v of Object.values(e.bindings)){used.add(v);if(!bound.has(v))bad('SBVR_UNBOUND_VARIABLE',`Variable ${v} is not quantified.`);}
        if(fact?.artifact.kind==='FactType'){
          const roles=fact.artifact.spec.roles as {name:string;conceptRef:string}[];
          const roleNames=new Set(roles.map(r=>r.name));
          if(Object.keys(e.bindings).length!==roles.length||Object.keys(e.bindings).some(r=>!roleNames.has(r)))
            bad('SBVR_ROLE_BINDINGS',`Supply every role of ${e.factRef} exactly once.`);
          for(const role of roles){
            const v=e.bindings[role.name];
            if(!v||bound.get(v)!==role.conceptRef)bad('BINDING_TYPE',`Role ${e.factRef}.${role.name} requires concept ${role.conceptRef}.`);
          }
        }
        break;
      }
      case 'all':case 'any':e.operands.forEach(expression);break;
      case 'not':expression(e.operand);break;
      case 'implies':expression(e.antecedent);expression(e.consequent);break;
    }
  }
  for(const e of [f.assertion,f.when,f.unless])if(e)expression(e);
  for(const v of bound.keys())if(!used.has(v))bad('SBVR_UNUSED_VARIABLE',`Variable ${v} is never used.`);
  if((spec.applicability.conditionText||spec.applicability.conditionRefs.length)&&!f.when)
    unsupported('SBVR_CONDITION_UNFORMALIZED','Source condition is not represented by a typed when expression.');
  if(spec.applicability.exceptionRefs.length&&!f.unless)
    unsupported('SBVR_EXCEPTION_UNFORMALIZED','Source exception is not represented by a typed unless expression.');
  if(!sound)return;
  const a=analyzeBody(f,rename);
  if(a.status==='inconclusive')unsupported('SBVR_CONSISTENCY_INCONCLUSIVE',`Propositional abstraction has ${a.atoms} atoms (maximum ${MAX_ATOMS}).`);
  else if(!a.applicable)unsupported('SBVR_UNREACHABLE_SCOPE','No propositional valuation is applicable under when/unless.');
  else if(!a.yes && f.modality!=='prohibition')bad('SBVR_CONTRADICTORY_BODY','No applicable propositional valuation satisfies the assertion; this is a body-level check, not a deontic proof.');
  else if(!a.yes || !a.no)issue('SBVR_CONSTANT_BODY','Assertion is constant in its abstract applicable scope; review for vacuity.',s,'warning');
  // Exact alpha-equivalent scopes only, not theorem proving. Pending/partial cases
  // are reported as potential conflict, not approved or rejected interpretations.
  if(a.status==='analyzed'&&a.applicable>0&&a.yes>0&&a.no>0&&sound)
    return {id:s.artifact.metadata.id,source:s,modality:f.modality,reviewed:review.status==='reviewed'&&review.completeness==='structured-draft',
      key:sortedJson({quantifiers:f.quantifiers.map(q=>({kind:q.kind,conceptRef:q.conceptRef})),assertion:canonicalExpr(f.assertion,rename),when:f.when?canonicalExpr(f.when,rename):null,unless:f.unless?canonicalExpr(f.unless,rename):null})};
  return;
}
export function inspectTypedConflicts(items:TypedConflict[],issue:Issue){
  const grouped=new Map<string,TypedConflict[]>();
  for(const item of items){const group=grouped.get(item.key)??[];group.push(item);grouped.set(item.key,group);}
  for(const group of grouped.values())for(const left of group)for(const right of group){
    if(left.id>=right.id)continue;
    const isOpposite=(a:Modality,b:Modality)=>a==='prohibition'&&(b==='obligation'||b==='necessity');
    if(isOpposite(left.modality,right.modality)||isOpposite(right.modality,left.modality))
      issue('SBVR_MODAL_CONFLICT',`Potential opposite modalities in exact alpha-equivalent abstract scope: ${left.id} and ${right.id}.`,left.source,left.reviewed&&right.reviewed?'error':'warning');
  }
}
