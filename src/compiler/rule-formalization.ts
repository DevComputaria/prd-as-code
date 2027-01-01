import type { Diagnostic, SourceArtifact } from '../domain/model.js';
import { isRecord, sortedJson } from '../domain/model.js';
import { analyzeLocalBranch, normalizeLocalBranch, liftChildFormula } from '../domain/sbvr-branch-analysis.js';
import type { LocalExpression as Expr, LocalBinding as TermRef } from '../domain/sbvr-branch-analysis.js';
import type { Modality } from './sbvr-typed.js';

type SourceAnchor={ref:string;digest:string;sourceRevision:string;sourceLocator:string;sourceTextSha256:string;parentFragmentRef:string;relation:'direct-structural-child';catalogRevision:string;catalogSha256:string};
type Branch={id:string;sourceFragmentRef:string;sourceAnchor?:SourceAnchor;modality:Modality;bind:TermRef[];when?:Expr;unless?:Expr;assertion:Expr};
interface CandidateSpec {
  target:{ref:string;digest:string};
  sourceIdentity:{candidateId:string;sourceRevision:string;sourceLocator:string;sourceTextSha256:string;canonicalCandidate:string};
  branches:Branch[];limitations:string[];questionRefs:string[];
  exclusiveGroups?:{facts:string[];sourceFragmentRef:string;rationale:string}[];
  eventTypes?:{id:string;factRef:string;sourceFragmentRef:string}[];
  temporalTests?:{id:string;policy:'synthetic-calendar-days-v1';maxDays:number;sourceFragmentRef:string;documentary:Record<string,unknown>;startEventRef:string;endEventRef:string}[];
}
type Issue=(code:string,message:string,source?:SourceArtifact,severity?:Diagnostic['severity'])=>void;
type Reference=(source:SourceArtifact,target:string,relation:string,kinds?:string[])=>void;
type Binding={conceptRef:string;used:boolean};
const sameSet=(a:Iterable<string>,b:Iterable<string>)=>JSON.stringify([...new Set(a)].sort())===JSON.stringify([...new Set(b)].sort());
function existingFacts(v:unknown,out=new Set<string>()):Set<string>{
  if(Array.isArray(v)){v.forEach(x=>existingFacts(x,out));return out;}
  if(isRecord(v)){
    if(v.op==='fact'&&typeof v.factRef==='string')out.add(v.factRef);
    Object.values(v).forEach(x=>existingFacts(x,out));
  }
  return out;
}
/** NATIVE-01: compile a candidate representation and references, never execute or approve it. */
export function inspectRuleFormalization(
  s:SourceArtifact,byId:Map<string,SourceArtifact>,identities:Map<string,string>,issue:Issue,reference:Reference
){
  const spec=s.artifact.spec as unknown as CandidateSpec;
  const fail=(code:string,message:string)=>issue(code,message,s);
  issue('RFORM_PENDING','Candidate formalization is draft-only: no rule execution, legal approval or compliance evidence.',s,'unsupported');
  reference(s,spec.target.ref,'formalizes-candidate',['BusinessRule']);
  const target=byId.get(spec.target.ref),source=spec.sourceIdentity;
  const identityKey=JSON.stringify([source.candidateId,source.sourceRevision,source.sourceLocator,source.sourceTextSha256]);
  if(identities.has(identityKey))fail('RFORM_DUPLICATE_SOURCE','Source candidate already mapped by '+identities.get(identityKey));
  identities.set(identityKey,s.artifact.metadata.id);
  let native:Record<string,unknown>|undefined;
  const expectedQuestions=new Set<string>();
  if(target?.artifact.kind==='BusinessRule'){
    native=target.artifact.spec;
    if(target.digest!==spec.target.digest)fail('RFORM_STALE_TARGET','Candidate is bound to an older BusinessRule digest.');
    if(native.profile!=='sbvr-typed/v2'||!isRecord(native.formulation)||!isRecord(native.review)||native.review.status!=='pending'||native.review.completeness!=='partial')
      fail('RFORM_TARGET_NOT_PARTIAL','NATIVE-01 requires an existing typed pending partial BusinessRule.');
    if(!isRecord(native.sourceIdentity)||native.sourceIdentity.identifier!==source.candidateId||native.sourceIdentity.revision!==source.sourceRevision||
        native.sourceIdentity.sourceLocator!==source.sourceLocator||native.sourceIdentity.sourceTextSha256!==source.sourceTextSha256)
      fail('RFORM_SOURCE_MISMATCH','Candidate source identity must match the pinned target exactly.');
    if(isRecord(native.review)){
      const limits=native.review.limitations as string[],questions=native.review.questionRefs as string[];
      if(!limits.every(x=>spec.limitations.includes(x)))fail('RFORM_LOST_LIMITATION','Candidate cannot omit original target limitations.');
      questions.forEach(q=>expectedQuestions.add(q));
    }
  }
  for(const q of spec.questionRefs){
    reference(s,q,'formalization-question',['OpenQuestion']);
    if(byId.get(q)?.artifact.spec.blocking!==true)fail('RFORM_QUESTION_NOT_BLOCKING','Candidate cannot resolve or replace a blocking question: '+q);
  }
  const branches=new Set<string>(),usedFacts=new Set<string>(),children=new Set<string>(),catalogs=new Set<string>();
  const nativeFacts=existingFacts(native?.formulation),fragmentId=source.sourceLocator.split('#')[1];
  type Role={name:string;conceptRef:string};
  const signature=(ref:string):Role[]|undefined=>{
    const f=byId.get(ref);return f?.artifact.kind==='FactType'?f.artifact.spec.roles as Role[]:undefined;
  };
  const sigKey=(roles:Role[])=>sortedJson([...roles].sort((a,b)=>a.name<b.name?-1:a.name>b.name?1:0));
  const exclusions=new Set<string>();
  for(const g of spec.exclusiveGroups??[]){
    const key=JSON.stringify([...g.facts].sort());if(exclusions.has(key))fail('RFORM_DUPLICATE_EXCLUSIVITY','Duplicate exclusion group.');exclusions.add(key);
    if(g.sourceFragmentRef!==fragmentId||!g.rationale.trim())fail('RFORM_EXCLUSIVITY_SOURCE','Exclusivity declaration must retain the source fragment and rationale.');
    const signatures=g.facts.map(f=>{reference(s,f,'formalization-exclusive-fact',['FactType']);if(!nativeFacts.has(f))fail('RFORM_EXCLUSIVITY_FACT','Exclusive fact is outside target vocabulary: '+f);return signature(f);});
    if(signatures.some(x=>!x)||new Set(signatures.filter((x):x is Role[]=>Boolean(x)).map(sigKey)).size!==1)
      fail('RFORM_EXCLUSIVITY_SIGNATURE','Mutually exclusive observations must have equal typed signatures.');
  }
  const events=new Map<string,{factRef:string;roles:Role[]}>(),usedEvents=new Set<string>(),usedTemporal=new Set<string>();
  const eventFactRefs=new Set<string>();
  for(const e of spec.eventTypes??[]){
    reference(s,e.factRef,'formalization-event-fact',['FactType']);
    if(events.has(e.id)||eventFactRefs.has(e.factRef))fail('RFORM_EVENT_DUPLICATE','Duplicate event identity or event fact.');
    eventFactRefs.add(e.factRef);
    if(e.sourceFragmentRef!==fragmentId||!nativeFacts.has(e.factRef))fail('RFORM_EVENT_SOURCE','Event must use the target source fragment and fact inventory.');
    const roles=signature(e.factRef);if(roles)events.set(e.id,{factRef:e.factRef,roles});
  }
  const temporal=new Map<string,NonNullable<CandidateSpec['temporalTests']>[number]>();
  for(const t of spec.temporalTests??[]){
    if(temporal.has(t.id))fail('RFORM_TEMPORAL_DUPLICATE','Duplicate synthetic constraint: '+t.id);
    temporal.set(t.id,t);
    if(t.sourceFragmentRef!==fragmentId||t.documentary.evidenceFragment!==fragmentId||t.documentary.relation!=='deadline'||t.documentary.amount!=='P'+t.maxDays+'D'||t.documentary.date!==null||!Array.isArray(native?.temporal)||!native.temporal.some(x=>sortedJson(x)===sortedJson(t.documentary)))
      fail('RFORM_TEMPORAL_SOURCE','Synthetic day bound must match exact documentary deadline in target; no month/year conversion.');
    const start=events.get(t.startEventRef),end=events.get(t.endEventRef);
    if(!start||!end||t.startEventRef===t.endEventRef||start.factRef===end.factRef||!start.roles.every(r=>end.roles.some(x=>x.name===r.name&&x.conceptRef===r.conceptRef)))
      fail('RFORM_TEMPORAL_EVENT','Distinct declared start/end events must share typed correlation roles.');
  }
  const signatures=new Map<string,{id:string;modality:Modality}[]>();
  const binder=(b:TermRef,scope:Map<string,Binding>)=>{
    reference(s,b.conceptRef,'formalization-quantifies',['Term']);
    if(scope.has(b.variable)){fail('RFORM_DUPLICATE_BINDER','Duplicate/shadowed binder: '+b.variable);return;}
    scope.set(b.variable,{conceptRef:b.conceptRef,used:false});
  };
  function expression(e:Expr,scope:Map<string,Binding>,allowTemporal=false):void{
    switch(e.op){
      case 'fact':{
        usedFacts.add(e.factRef);reference(s,e.factRef,'formalization-uses-fact',['FactType']);
        const f=byId.get(e.factRef);
        if(f?.artifact.kind==='FactType'){
          const roles=f.artifact.spec.roles as {name:string;conceptRef:string}[];
          if(!sameSet(Object.keys(e.bindings),roles.map(r=>r.name)))fail('RFORM_FACT_ROLES','Exactly the declared fact roles are required: '+e.factRef);
          for(const role of roles){
            const variable=e.bindings[role.name],b=variable===undefined?undefined:scope.get(variable);
            if(!b||b.conceptRef!==role.conceptRef)fail('RFORM_BINDING_TYPE','Free or ill-typed role binding: '+e.factRef+'/'+role.name);
            if(b)b.used=true;
          }
        }
        break;
      }
      case 'all':case 'any':e.operands.forEach(x=>expression(x,scope,allowTemporal));break;
      case 'not':expression(e.operand,scope,allowTemporal);break;
      case 'implies':expression(e.antecedent,scope,allowTemporal);expression(e.consequent,scope,allowTemporal);break;
      case 'forall':case 'exists':{
        const nested=new Map(scope);binder({variable:e.variable,conceptRef:e.conceptRef},nested);expression(e.body,nested,allowTemporal);
        if(!scope.has(e.variable)&&!nested.get(e.variable)?.used)fail('RFORM_UNUSED_BINDER','Unused local binder: '+e.variable);
        break;
      }
      case 'elapsedDays':{
        if(!allowTemporal)fail('RFORM_TEMPORAL_SCOPE','Synthetic elapsedDays cannot decide a guard or exception.');
        const t=temporal.get(e.constraintRef);usedTemporal.add(e.constraintRef);
        if(!t||t.startEventRef!==e.start.eventRef||t.endEventRef!==e.end.eventRef)fail('RFORM_TEMPORAL_EVENT','Synthetic expression must reference the declared start/end events.');
        for(const ev of [e.start,e.end]){
          usedEvents.add(ev.eventRef);
          const event=events.get(ev.eventRef);if(!event){fail('RFORM_TEMPORAL_EVENT','Unknown event '+ev.eventRef);continue;}
          if(!sameSet(Object.keys(ev.bindings),event.roles.map(r=>r.name)))fail('RFORM_EVENT_ROLES','Every event role must be bound.');
          for(const role of event.roles){const variable=ev.bindings[role.name],b=variable===undefined?undefined:scope.get(variable);
            if(!b||b.conceptRef!==role.conceptRef)fail('RFORM_BINDING_TYPE','Free or ill-typed event role: '+role.name);if(b)b.used=true;}
        }
        const start=events.get(e.start.eventRef);
        if(start&&!start.roles.every(r=>e.start.bindings[r.name]===e.end.bindings[r.name]))fail('RFORM_EVENT_CORRELATION','Start/end events must bind the same correlation variables.');
        break;
      }
    }
  }
  for(const branch of spec.branches){
    if(branches.has(branch.id))fail('RFORM_DUPLICATE_BRANCH','Duplicate branch: '+branch.id);branches.add(branch.id);
    const fragment=source.sourceLocator.split('#');
    if(branch.sourceAnchor){
      const anchor=branch.sourceAnchor,child=byId.get(anchor.ref),childFragment=anchor.sourceLocator.split('#');
      reference(s,anchor.ref,'formalization-branch-source',['BusinessRule']);
      if(children.has(anchor.ref)||anchor.ref===spec.target.ref)fail('RFORM_BRANCH_ANCHOR','Each anchored branch needs its own child rule.');children.add(anchor.ref);
      catalogs.add(anchor.catalogRevision+':'+anchor.catalogSha256);
      if(fragment.length!==2||childFragment.length!==2||anchor.parentFragmentRef!==fragment[1]||fragment[0]!==childFragment[0]||childFragment[1]!==branch.sourceFragmentRef||fragment[1]===childFragment[1])
        fail('RFORM_BRANCH_SOURCE','Explicit child anchor must identify a distinct fragment in the same source act.');
      if(child?.artifact.kind==='BusinessRule'){
        const cs=child.artifact.spec;
        if(child.digest!==anchor.digest)fail('RFORM_BRANCH_STALE_TARGET','Child rule digest is stale: '+anchor.ref);
        if(!isRecord(cs.sourceIdentity)||cs.sourceIdentity.revision!==anchor.sourceRevision||cs.sourceIdentity.sourceLocator!==anchor.sourceLocator||cs.sourceIdentity.sourceTextSha256!==anchor.sourceTextSha256)
          fail('RFORM_BRANCH_SOURCE','Child anchor source identity must match its pinned rule.');
        if(cs.profile!=='sbvr-typed/v2'||!isRecord(cs.formulation)||!isRecord(cs.review)||cs.review.status!=='pending')
          fail('RFORM_BRANCH_ANCHOR','Child must be a typed pending BusinessRule with a formula.');
        else{
          if(branch.modality!==cs.modality)fail('RFORM_MODALITY','Anchored branch modality must match its child BusinessRule.');
          const lifted=liftChildFormula(cs.formulation as unknown as Parameters<typeof liftChildFormula>[0]);
          if(!lifted||sortedJson(normalizeLocalBranch(lifted))!==sortedJson(normalizeLocalBranch(branch)))
            fail('RFORM_BRANCH_CHILD_FORMULA','Anchored branch must preserve the child formula under supported lexical lifting.');
          if(!(cs.review.limitations as string[]).every(x=>spec.limitations.includes(x)))fail('RFORM_LOST_LIMITATION','Candidate cannot omit child limitations.');
          (cs.review.questionRefs as string[]).forEach(q=>expectedQuestions.add(q));
        }
      }
    }else{
      if(fragment.length!==2||!fragment[1]||branch.sourceFragmentRef!==fragment[1])fail('RFORM_BRANCH_SOURCE','Unanchored branch must use the target source fragment.');
      if(native&&branch.modality!==native.modality)fail('RFORM_MODALITY','Unanchored branch modality must match its target BusinessRule.');
    }
    const scope=new Map<string,Binding>();
    branch.bind.forEach(b=>binder(b,scope));
    if(branch.when)expression(branch.when,scope);
    if(branch.unless)expression(branch.unless,scope);
    expression(branch.assertion,scope,true);
    for(const [v,b] of scope)if(!b.used)fail('RFORM_UNUSED_BINDER','Unused branch binder: '+v);
    const analysis=analyzeLocalBranch(branch);
    if(analysis.scope==='impossible-abstraction')issue('RFORM_BRANCH_SCOPE_IMPOSSIBLE',branch.id+': no Boolean completion of guard/exception admits this scope; not a legal determination.',s,'warning');
    if(analysis.assertion==='contradiction-abstraction')issue('RFORM_BRANCH_ASSERTION_CONTRADICTION',branch.id+': assertion contradictory in applicable Boolean completions.',s,'warning');
    if(analysis.assertion==='tautology-abstraction')issue('RFORM_BRANCH_ASSERTION_TAUTOLOGY',branch.id+': assertion vacuous in applicable Boolean completions.',s,'warning');
    if(analysis.scope==='inconclusive'||analysis.assertion==='inconclusive')issue('RFORM_BRANCH_ANALYSIS_INCONCLUSIVE',branch.id+': bounded abstraction cannot decide '+analysis.reason+'.',s,'warning');
    const key=sortedJson(normalizeLocalBranch(branch)),priors=signatures.get(key)??[];
    for(const prior of priors)if(prior.modality!==branch.modality&&[prior.modality,branch.modality].includes('prohibition')&&[prior.modality,branch.modality].some(m=>m==='obligation'||m==='necessity'))
      issue('RFORM_BRANCH_POTENTIAL_MODAL_CONFLICT',prior.id+' / '+branch.id+': opposite modalities in exact normalized branch shape; not a deontic proof.',s,'warning');
    priors.push({id:branch.id,modality:branch.modality});signatures.set(key,priors);
  }
  if(!sameSet(usedTemporal,temporal.keys())||!sameSet(usedEvents,events.keys()))fail('RFORM_TEMPORAL_UNUSED','Declared events and synthetic constraints must be used exactly in assertion AST.');
  if(catalogs.size>1)fail('RFORM_BRANCH_CATALOG','Anchors in one composition must use the same catalog revision and digest.');
  if(native&&!sameSet(expectedQuestions,spec.questionRefs))fail('RFORM_QUESTION_SCOPE','Candidate must preserve exact target and child question references.');
  if(native&&!sameSet(usedFacts,existingFacts(native.formulation)))fail('RFORM_FACT_SCOPE','Candidate must preserve the exact target FactType inventory.');
}
