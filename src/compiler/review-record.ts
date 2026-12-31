import type { Diagnostic, SourceArtifact } from '../domain/model.js';

interface ReviewSource {
  repository:string;revision:string;recordId:string;exportPath:string;exportSha256:string;
  graphPath:string;graphSha256:string;commentRepository:string;issue:number;commentId:number;
  commentUrl:string;account:{login:string;id:number};createdAt:string;updatedAt:string;
  bodySha256:string;receiptSha256:string;receiptPath:string;
}
interface ReviewSpec {
  reviewKind:'technical-recommendation'|'legal-draft-pending';
  source:ReviewSource; sourceRevision:string; projectionSha256:string;
  recommendation:string; targets:{ref:string;kind:'OpenQuestion'|'BusinessRule'|'Requirement';digest:string}[];
  answers:{id:string;questionRef:string;disposition:string;alternative?:string}[];
}
type Issue=(code:string,message:string,source?:SourceArtifact,severity?:Diagnostic['severity'])=>void;
type Reference=(source:SourceArtifact,target:string,relation:string,kinds?:string[])=>void;
const fullRepo=/^[A-Za-z0-9_.-]+\/[A-Za-z0-9_.-]+$/;
const safePath=(s:string)=>s.split('/').every(x=>x&&x!=='.'&&x!=='..'&&!x.includes('\\'));
function validTimestamp(s:string){
  const parsed=new Date(s);
  return Number.isFinite(parsed.getTime())&&parsed.toISOString()===s.replace(/Z$/,s.includes('.')?'Z':'.000Z');
}
/** Validate local identities and references; external source authentication is an importer concern. */
export function inspectReviewRecord(s:SourceArtifact,byId:Map<string,SourceArtifact>,identities:Map<string,string>,issue:Issue,reference:Reference){
  const spec=s.artifact.spec as unknown as ReviewSpec, source=spec.source;
  const bad=(code:string,message:string)=>issue(code,message,s);
  if(s.artifact.metadata.status!=='draft')bad('REVIEW_RECORD_NOT_DRAFT','ReviewRecord v1 is pending only; it cannot be active or deprecated.');
  issue('REVIEW_RECORD_PENDING','A submitted review is not verified competence, legal approval or operational evidence.',s,'unsupported');
  if(!fullRepo.test(source.repository)||!fullRepo.test(source.commentRepository)||!safePath(source.exportPath)||!safePath(source.graphPath)||!safePath(source.receiptPath))bad('REVIEW_SOURCE_IDENTITY','Invalid repository or relative source path.');
  const expected='https://github.com/'+source.commentRepository+'/issues/'+source.issue+'#issuecomment-'+source.commentId;
  if(source.commentUrl!==expected)bad('REVIEW_COMMENT_IDENTITY','Comment URL must match repository, issue and comment ID.');
  if(source.recordId!==`github-comment-${source.commentId}-sha256-${source.bodySha256}`)bad('REVIEW_RECORD_IDENTITY','Record ID must bind comment ID and exact body hash.');
  if(!validTimestamp(source.createdAt)||!validTimestamp(source.updatedAt)||Date.parse(source.updatedAt)<Date.parse(source.createdAt))bad('REVIEW_TIMESTAMP','Review timestamps must be valid UTC times in chronological order.');
  const key=JSON.stringify([source.commentRepository,source.commentId,source.bodySha256]);
  if(identities.has(key))bad('REVIEW_DUPLICATE_SOURCE',`Same comment version already mapped by ${identities.get(key)}.`);
  identities.set(key,s.artifact.metadata.id);
  const unique=new Set<string>(),types=new Set<string>(),questions=new Set<string>();
  for(const t of spec.targets){
    if(unique.has(t.ref))bad('REVIEW_DUPLICATE_TARGET','Review target repeated: '+t.ref);
    unique.add(t.ref);types.add(t.kind);
    reference(s,t.ref,'reviews-'+(t.kind==='OpenQuestion'?'question':t.kind==='BusinessRule'?'rule':'requirement'),[t.kind]);
    const target=byId.get(t.ref);
    if(target&&target.digest!==t.digest)bad('REVIEW_STALE_TARGET','Review target digest is stale: '+t.ref);
    if(t.kind==='OpenQuestion'){questions.add(t.ref);if(target?.artifact.spec.blocking!==true)bad('REVIEW_QUESTION_NOT_BLOCKING','Pending record cannot resolve reviewed question: '+t.ref);}
  }
  for(const type of ['OpenQuestion','BusinessRule','Requirement'])if(!types.has(type))bad('REVIEW_TARGET_COVERAGE','Missing review target type: '+type);
  const ids=new Set<string>(),answered=new Set<string>();
  for(const a of spec.answers){
    if(ids.has(a.id))bad('REVIEW_DUPLICATE_ANSWER','Duplicate answer '+a.id);
    ids.add(a.id);answered.add(a.questionRef);
    if(!questions.has(a.questionRef))bad('REVIEW_ANSWER_SCOPE','Answer references a question outside pinned review targets: '+a.questionRef);
    if(spec.reviewKind==='technical-recommendation'&&!['recomendar','solicitar-ajuste','inconclusivo','fora-escopo'].includes(a.disposition))bad('REVIEW_WRONG_DISPOSITION','Technical recommendation cannot claim a legal conclusion.');
    if(spec.reviewKind==='legal-draft-pending'&&!['admitido','vedado','condicional','inconclusivo','fora-escopo'].includes(a.disposition))bad('REVIEW_WRONG_DISPOSITION','Legal draft conclusion has wrong type.');
  }
  for(const q of questions)if(!answered.has(q))bad('REVIEW_ANSWER_SCOPE','Pinned question has no answer: '+q);
  if(spec.reviewKind==='legal-draft-pending'&&spec.recommendation==='aprovar-recomendacao')bad('REVIEW_LEGAL_PROMOTION','Pending legal draft cannot claim approval.');
}
