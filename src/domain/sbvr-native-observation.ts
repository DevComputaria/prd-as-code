import { IntentError,isRecord,sortedJson } from './model.js';
import {digest} from './digest.js';
import type {Model as ProductModel,SourceArtifact} from './model.js';
import type {LocalExpression,LocalBranch} from './sbvr-branch-analysis.js';
import {evaluateOpenWorld,validateModel} from './sbvr-experimental.js';
import type {Model as FactualModel,Expr,Snapshot,Signature} from './sbvr-experimental.js';

export const OBSERVATION_SCHEMA='sbvr-observation/v1' as const;
type Pin={ref:string;digest:string};
interface NativeCandidateSpec {target:Pin;profile:string;branches:(LocalBranch&{id:string})[];claim:string;strictGate:string;
  exclusiveGroups?:{facts:string[];sourceFragmentRef:string;rationale:string}[];
  eventTypes?:{id:string;factRef:string;sourceFragmentRef:string}[];
  temporalTests?:{id:string;policy:'synthetic-calendar-days-v1';maxDays:number;sourceFragmentRef:string;documentary:Record<string,unknown>;startEventRef:string;endEventRef:string}[];
}
function exact(x:unknown,keys:string[]):x is Record<string,unknown>{
  return isRecord(x)&&keys.every(k=>Object.hasOwn(x,k))&&Object.keys(x).length===keys.length;
}
function bad(message:string):never{throw new IntentError('INVALID_OBSERVATION_MODEL',message);}
interface Adapted {source:SourceArtifact;target:Pin;factual:FactualModel;extensions?:{exclusiveGroups?:NativeCandidateSpec['exclusiveGroups'];eventFacts?:NativeCandidateSpec['eventTypes'];temporalTests?:NativeCandidateSpec['temporalTests']}}
function adapt(product:ProductModel,id:string):Adapted{
  if(product.diagnostics.some(d=>d.severity==='error'))throw new IntentError('INVALID_OBSERVATION_MODEL','Compile and validate the product before observing a candidate.');
  const byId=new Map(product.artifacts.map(a=>[a.artifact.metadata.id,a])),source=byId.get(id);
  if(!source||source.artifact.kind!=='RuleFormalization')throw new IntentError('UNKNOWN_FORMALIZATION',id);
  const spec=source.artifact.spec as unknown as NativeCandidateSpec;
  if(source.artifact.metadata.status!=='draft'||spec.profile!=='sbvr-typed/v3'||spec.claim!=='candidate-factual-observation-only'||spec.strictGate!=='blocked')
    bad('Observation accepts a draft candidate only.');
  const target=byId.get(spec.target.ref);
  if(target?.artifact.kind!=='BusinessRule'||target.digest!==spec.target.digest)bad('Candidate target digest is stale or unavailable.');
  const concepts=new Set<string>(),facts=new Map<string,Signature>();
  const concept=(id:string)=>{
    if(byId.get(id)?.artifact.kind!=='Term')bad('Unknown native Term '+id);
    concepts.add(id);return id;
  };
  const roleSignature=(ref:string):Signature=>{
    const f=byId.get(ref);if(f?.artifact.kind!=='FactType')bad('Unknown native FactType '+ref);
    const roles=f.artifact.spec.roles as {name:string;conceptRef:string}[];
    return Object.fromEntries(roles.map(r=>[r.name,concept(r.conceptRef)]));
  };
  const events=new Map<string,Signature>((spec.eventTypes??[]).map(e=>[e.id,roleSignature(e.factRef)]));
  const temporal=new Map((spec.temporalTests??[]).map(t=>[t.id,t]));
  function expr(e:LocalExpression):Expr{
    switch(e.op){
      case 'fact':{
        facts.set(e.factRef,roleSignature(e.factRef));
        return {op:'fact',fact:e.factRef,bindings:e.bindings};
      }
      case 'not':return {op:'not',operand:expr(e.operand)};
      case 'all':case 'any':return {op:e.op,operands:e.operands.map(expr)};
      case 'implies':return {op:'implies',antecedent:expr(e.antecedent),consequent:expr(e.consequent)};
      case 'forall':case 'exists':return {op:e.op,variable:e.variable,concept:concept(e.conceptRef),body:expr(e.body)};
      case 'elapsedDays':{
        const t=temporal.get(e.constraintRef);
        if(!t||t.policy!=='synthetic-calendar-days-v1'||t.startEventRef!==e.start.eventRef||t.endEventRef!==e.end.eventRef)bad('Invalid synthetic temporal constraint.');
        return {op:'elapsedDays',policy:t.policy,maxDays:t.maxDays,start:{event:e.start.eventRef,bindings:e.start.bindings},end:{event:e.end.eventRef,bindings:e.end.bindings}};
      }
      default:return bad('Unsupported native observation expression.');
    }
  }
  const branches=spec.branches.map(b=>({id:b.id,bind:b.bind.map(q=>({variable:q.variable,concept:concept(q.conceptRef)})),
    ...(b.when?{when:expr(b.when)}:{}),...(b.unless?{unless:expr(b.unless)}:{}),assertion:expr(b.assertion)}));
  const factual={types:[...concepts].sort(),predicates:Object.fromEntries([...facts].sort(([a],[b])=>a<b?-1:a>b?1:0)),eventTypes:Object.fromEntries(events),branches,...(spec.exclusiveGroups?{exclusiveFacts:spec.exclusiveGroups.map(g=>g.facts)}:{})};
  validateModel(factual);
  return {source,target:spec.target,factual,extensions:{...(spec.exclusiveGroups?{exclusiveGroups:spec.exclusiveGroups}:{}),...(spec.eventTypes?{eventFacts:spec.eventTypes}:{}),...(spec.temporalTests?{temporalTests:spec.temporalTests}:{})}};
}
function pin(a:SourceArtifact):Pin{return {ref:a.artifact.metadata.id,digest:a.digest};}
function describe(a:Adapted){
  return {schemaVersion:OBSERVATION_SCHEMA,formalization:pin(a.source),businessRule:a.target,datasetKind:'synthetic' as const,
    types:a.factual.types,predicates:a.factual.predicates,eventTypes:a.factual.eventTypes,...a.extensions,
    claim:'synthetic-factual-observation-only' as const,strictGate:'blocked' as const,operationalEvidence:'not-collected' as const};
}
/** Read-only snapshot contract derived from compiled native Term and FactType identities. */
export function describeObservation(product:ProductModel,id:string){return describe(adapt(product,id));}
/** Read-only observation of a draft; no pass/fail compliance status and no artifact write. */
export function observeCandidate(product:ProductModel,id:string,input:unknown){
  const a=adapt(product,id);
  if(!exact(input,['schemaVersion','formalization','datasetKind','snapshot'])||input.schemaVersion!==OBSERVATION_SCHEMA||input.datasetKind!=='synthetic'
    ||!exact(input.formalization,['ref','digest'])||!exact(input.snapshot,['domains','facts','events']))
    throw new IntentError('INVALID_OBSERVATION_SNAPSHOT','Expected synthetic sbvr-observation/v1 with exact snapshot fields.');
  if(input.formalization.ref!==id||input.formalization.digest!==a.source.digest)
    throw new IntentError('STALE_OBSERVATION_TARGET','Snapshot must bind the exact current RuleFormalization ID and digest.');
  if(!Array.isArray(input.snapshot.events)||(!Object.keys(a.factual.eventTypes).length&&input.snapshot.events.length!==0))
    throw new IntentError('INVALID_OBSERVATION_SNAPSHOT','Only explicitly declared synthetic events are accepted.');
  try{
    const result=evaluateOpenWorld(a.factual,input.snapshot as unknown as Snapshot);
    return {...describe(a),snapshotDigest:digest(sortedJson(input)),observations:result.observations,incompleteBranches:result.incompleteBranches};
  }catch(error){throw new IntentError('INVALID_OBSERVATION_SNAPSHOT',(error as Error).message);}
}
