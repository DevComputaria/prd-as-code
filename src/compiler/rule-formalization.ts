import type { Diagnostic, SourceArtifact } from '../domain/model.js';
import { isRecord } from '../domain/model.js';
import type { Modality } from './sbvr-typed.js';

type TermRef={variable:string;conceptRef:string};
type Expr=
  | {op:'fact';factRef:string;bindings:Record<string,string>}
  | {op:'all'|'any';operands:Expr[]}
  | {op:'not';operand:Expr}
  | {op:'implies';antecedent:Expr;consequent:Expr}
  | {op:'forall'|'exists';variable:string;conceptRef:string;body:Expr};
type Branch={id:string;sourceFragmentRef:string;modality:Modality;bind:TermRef[];when?:Expr;unless?:Expr;assertion:Expr};
interface CandidateSpec {
  target:{ref:string;digest:string};
  sourceIdentity:{candidateId:string;sourceRevision:string;sourceLocator:string;sourceTextSha256:string;canonicalCandidate:string};
  branches:Branch[];limitations:string[];questionRefs:string[];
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
      if(!sameSet(questions,spec.questionRefs))fail('RFORM_QUESTION_SCOPE','Candidate must preserve exact original question references.');
    }
  }
  for(const q of spec.questionRefs){
    reference(s,q,'formalization-question',['OpenQuestion']);
    if(byId.get(q)?.artifact.spec.blocking!==true)fail('RFORM_QUESTION_NOT_BLOCKING','Candidate cannot resolve or replace a blocking question: '+q);
  }
  const branches=new Set<string>(),usedFacts=new Set<string>();
  const binder=(b:TermRef,scope:Map<string,Binding>)=>{
    reference(s,b.conceptRef,'formalization-quantifies',['Term']);
    if(scope.has(b.variable)){fail('RFORM_DUPLICATE_BINDER','Duplicate/shadowed binder: '+b.variable);return;}
    scope.set(b.variable,{conceptRef:b.conceptRef,used:false});
  };
  function expression(e:Expr,scope:Map<string,Binding>):void{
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
      case 'all':case 'any':e.operands.forEach(x=>expression(x,scope));break;
      case 'not':expression(e.operand,scope);break;
      case 'implies':expression(e.antecedent,scope);expression(e.consequent,scope);break;
      case 'forall':case 'exists':{
        const nested=new Map(scope);binder({variable:e.variable,conceptRef:e.conceptRef},nested);expression(e.body,nested);
        if(!scope.has(e.variable)&&!nested.get(e.variable)?.used)fail('RFORM_UNUSED_BINDER','Unused local binder: '+e.variable);
        break;
      }
    }
  }
  for(const branch of spec.branches){
    if(branches.has(branch.id))fail('RFORM_DUPLICATE_BRANCH','Duplicate branch: '+branch.id);branches.add(branch.id);
    // This initial contract anchors every branch to its own target fragment.
    // Cross-device/mixed modalities need an explicit provenance graph in NATIVE-02+.
    const fragment=source.sourceLocator.split('#');
    if(fragment.length!==2||!fragment[1]||branch.sourceFragmentRef!==fragment[1])fail('RFORM_BRANCH_SOURCE','Branch must use the target source fragment in NATIVE-01.');
    if(native&&branch.modality!==native.modality)fail('RFORM_MODALITY','Branch modality must match its target BusinessRule.');
    const scope=new Map<string,Binding>();
    branch.bind.forEach(b=>binder(b,scope));
    if(branch.when)expression(branch.when,scope);
    if(branch.unless)expression(branch.unless,scope);
    expression(branch.assertion,scope);
    for(const [v,b] of scope)if(!b.used)fail('RFORM_UNUSED_BINDER','Unused branch binder: '+v);
  }
  if(native&&!sameSet(usedFacts,existingFacts(native.formulation)))fail('RFORM_FACT_SCOPE','Candidate must preserve the exact target FactType inventory in NATIVE-01.');
}
