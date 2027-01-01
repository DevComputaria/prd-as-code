import json
from pathlib import Path
r=Path(__file__).resolve().parents[1] / 'framework/schemas';r.mkdir(parents=True,exist_ok=True)
def obj(p,req=None): return {'type':'object','properties':p,'required':list(p) if req is None else req,'additionalProperties':False}
def arr(v,minimum=0):return {'type':'array','items':v,'minItems':minimum}
s={'type':'string','minLength':1}; ident={'type':'string','pattern':'^[A-Z][A-Z0-9]*-[A-Za-z0-9][A-Za-z0-9-]*$'}
ref={'type':'string','pattern':'^[A-Z][A-Z0-9]*-[A-Za-z0-9][A-Za-z0-9-]*(#[A-Za-z0-9_-]+)?$'}
scalar={'type':['string','number','boolean']};scalar_map={'type':'object','additionalProperties':scalar}
def const(v):return {'const':v}
link=obj({'relation':{'enum':['uses','depends-on','governed-by','performed-by','defines','satisfies','verifies','contains','related-to','realized-by','derived-from']},'target':ref})
expr={'oneOf':[obj({'factRef':ident,'bindings':{'type':'object','additionalProperties':s}}),obj({'not':{'$ref':'#/$defs/expression'}}),obj({'all':arr({'$ref':'#/$defs/expression'},1)}),obj({'any':arr({'$ref':'#/$defs/expression'},1)}),obj({'implies':obj({'if':{'$ref':'#/$defs/expression'},'then':{'$ref':'#/$defs/expression'}})})]}
variable=obj({'name':s,'type':{'enum':['boolean','number','string']},'values':dict(arr(scalar,1),uniqueItems=True)},['name','type'])
plain=obj({'profile':const('product-core/v1'),'description':s})
specs={k:plain for k in ['Actor','Journey','UseCase','BoundedContext']}
specs['Term']=obj({'profile':const('sbvr-core/v1'),'definition':s,'designations':arr(s,1)},['profile','definition'])
specs['FactType']=obj({'profile':const('sbvr-core/v1'),'reading':s,'roles':arr(obj({'name':s,'conceptRef':ident}),1)})
specs['BusinessRule']=obj({'profile':const('sbvr-core/v1'),'statement':s,'formulation':obj({'modality':{'enum':['necessity','obligation','prohibition','permission']},'forEach':obj({'variable':s,'conceptRef':ident}),'assertion':{'$ref':'#/$defs/expression'}})},['profile','statement'])
# Additive versioned subset, with a separate recursive expression grammar.
typed_expr_ref={'$ref':'#/$defs/typedExpression'}
typed_expr={'oneOf':[
 obj({'op':const('fact'),'factRef':ident,'bindings':{'type':'object','additionalProperties':s}}),
 obj({'op':{'enum':['all','any']},'operands':arr(typed_expr_ref,2)}),
 obj({'op':const('not'),'operand':typed_expr_ref}),
 obj({'op':const('implies'),'antecedent':typed_expr_ref,'consequent':typed_expr_ref})
]}
sha={'type':'string','pattern':'^[a-f0-9]{64}$'}
commit={'type':'string','pattern':'^[a-f0-9]{40}$'}
concept_identity=obj({'system':s,'identifier':s,'revision':commit})
rule_identity=obj({'system':s,'identifier':s,'revision':commit,'sourceLocator':s,'snapshotSha256':sha,'sourceTextSha256':sha,'navigatorRevision':commit},['system','identifier','revision'])
specs['Term']={'oneOf':[specs['Term'],obj({'profile':const('sbvr-typed/v2'),'definition':s,'designations':arr(s,1),'sourceIdentity':concept_identity},['profile','definition'])]}
specs['FactType']={'oneOf':[specs['FactType'],obj({'profile':const('sbvr-typed/v2'),'reading':s,'roles':arr(obj({'name':s,'conceptRef':ident}),1),'sourceIdentity':concept_identity},['profile','reading','roles'])]}
quantifier=obj({'kind':{'enum':['forall','exists']},'variable':{'type':'string','pattern':'^[A-Za-z][A-Za-z0-9_]*$'},'conceptRef':ident})
typed_formulation=obj({'modality':{'enum':['necessity','obligation','prohibition','permission']},'quantifiers':arr(quantifier,1),'assertion':typed_expr_ref,'when':typed_expr_ref,'unless':typed_expr_ref},['modality','quantifiers','assertion'])
review=obj({'status':{'enum':['pending','reviewed']},'completeness':{'enum':['structured-draft','partial','review-required']},'limitations':arr(s),'questionRefs':arr(ident),'reviewedBy':s},['status','completeness','limitations','questionRefs'])
temporal=obj({'relation':{'enum':['minimum','maximum','deadline','periodicity','extension','effective']},'amount':{'type':['string','null'],'pattern':r'^P(?=\d)(?:\d+Y)?(?:\d+M)?(?:\d+D)?$'},'event':s,'date':{'type':['string','null'],'pattern':r'^\d{4}-\d{2}-\d{2}$'},'evidenceFragment':s,'note':s})
applicability=obj({'conditionText':{'type':['string','null']},'conditionRefs':arr(s),'exceptionRefs':arr(s)},['conditionText','conditionRefs','exceptionRefs'])
specs['BusinessRule']={'oneOf':[specs['BusinessRule'],obj({'profile':const('sbvr-typed/v2'),'statement':s,'formulation':typed_formulation,'review':review,'applicability':applicability,'temporal':arr(temporal),'sourceIdentity':rule_identity,'scopeKind':s,'modality':{'enum':['necessity','obligation','prohibition','permission']}},['profile','statement','review','applicability','temporal','modality'])]}
specs['Requirement']=obj({'profile':const('reqif-core/v1'),'category':{'enum':['functional','quality','constraint']},'statement':s,'acceptance':arr(s,1),'parentRef':ident,'attributes':scalar_map,'externalRefs':arr(obj({'system':s,'identifier':s}))},['profile','category','statement','acceptance'])
specs['Decision']=obj({'profile':const('dmn-table/v1'),'hitPolicy':const('UNIQUE'),'inputs':arr(variable,1),'output':variable,'rules':arr(obj({'id':s,'when':scalar_map,'then':scalar}),1),'cases':arr(obj({'id':s,'scenario':ident,'input':scalar_map,'expected':scalar},['id','input','expected']))})
node=obj({'id':s,'type':{'enum':['startEvent','endEvent','task','businessRuleTask','exclusiveGateway']},'title':s,'decisionRef':ident},['id','type'])
specs['Process']=obj({'profile':const('process-basic/v1'),'nodes':arr(node,2),'flows':arr(obj({'id':s,'from':s,'to':s,'label':s,'default':{'type':'boolean'}},['id','from','to']),1),'scenarios':arr(ident)},['profile','nodes','flows'])
specs['Behavior']=obj({'profile':const('behavior-core/v1'),'given':arr(s,1),'when':arr(s,1),'then':arr(s,1)})
specs['Evidence']=obj({'profile':const('evidence/v1'),'subjectRef':ident,'subjectDigest':{'type':'string','pattern':'^sha256:[a-f0-9]{64}$'},'commit':s,'producer':s,'executedAt':s,'outcome':{'enum':['passed','failed','inconclusive']},'resultPath':s},['profile','subjectRef','subjectDigest','commit','producer','executedAt','outcome'])
specs['OpenQuestion']=obj({'profile':const('product-core/v1'),'question':s,'blocking':{'type':'boolean'},'suggestions':arr(s)},['profile','question','blocking'])
# A review submission is not an Evidence artifact or an approval. v1
# intentionally imports only pending, non-authoritative review records.
review_digest={'type':'string','pattern':'^sha256:[a-f0-9]{64}$'}
review_timestamp={'type':'string','pattern':r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d{3})?Z$'}
review_account=obj({'login':s,'id':{'type':'integer','minimum':1}})
review_source=obj({'repository':s,'revision':commit,'recordId':s,'exportPath':s,'exportSha256':sha,'graphPath':s,'graphSha256':sha,'commentRepository':s,'issue':{'type':'integer','minimum':1},'commentId':{'type':'integer','minimum':1},'commentUrl':s,'account':review_account,'createdAt':review_timestamp,'updatedAt':review_timestamp,'bodySha256':sha,'receiptSha256':sha,'receiptPath':s})
review_target=obj({'ref':ident,'kind':{'enum':['OpenQuestion','BusinessRule','Requirement']},'digest':review_digest})
review_answer=obj({'id':s,'questionRef':ident,'disposition':{'enum':['recomendar','solicitar-ajuste','inconclusivo','fora-escopo','admitido','vedado','condicional']},'alternative':s,'interpretation':s,'rationale':s,'conditions':arr(s),'references':arr(s,1),'evidenceRequirements':arr(s),'openPoints':arr(s,1)},['id','questionRef','disposition','rationale','conditions','references','evidenceRequirements','openPoints'])
specs['ReviewRecord']=obj({
 'profile':const('review-record/v1'),'reviewKind':{'enum':['technical-recommendation','legal-draft-pending']},
 'source':review_source,'sourceRevision':commit,'projectionSha256':sha,
 'submissionMode':{'enum':['assistant-mediated-user-authorized','direct-declared']},
 'reviewRole':s,'reviewAuthority':s,'conflictOfInterest':s,'recommendation':{'enum':['aprovar-recomendacao','requer-ajustes','requer-revisao','inconclusivo']},'reviewNotes':s,
 'competence':const('not-verified'),'legalApproval':const('not-granted'),'operationalEvidence':const('not-collected'),'strictGate':const('blocked'),
 'targets':arr(review_target,3),'answers':arr(review_answer,1)
})

# REG-19 / NATIVE-01: a draft-only candidate, not a replacement BusinessRule.
local_ref={'$ref':'#/$defs/localExpression'}
observed_event=obj({'eventRef':ident,'bindings':{'type':'object','additionalProperties':s}})
local_expr={'oneOf':[
 obj({'op':const('fact'),'factRef':ident,'bindings':{'type':'object','additionalProperties':s}}),
 obj({'op':{'enum':['all','any']},'operands':arr(local_ref,2)}),
 obj({'op':const('not'),'operand':local_ref}),
 obj({'op':const('implies'),'antecedent':local_ref,'consequent':local_ref}),
 obj({'op':{'enum':['forall','exists']},'variable':{'type':'string','pattern':'^[A-Za-z][A-Za-z0-9_]*$'},'conceptRef':ident,'body':local_ref}),
 obj({'op':const('elapsedDays'),'constraintRef':s,'start':observed_event,'end':observed_event})
]}
local_bind=obj({'variable':{'type':'string','pattern':'^[A-Za-z][A-Za-z0-9_]*$'},'conceptRef':ident})
branch_anchor=obj({'ref':ident,'digest':review_digest,'sourceRevision':commit,'sourceLocator':s,'sourceTextSha256':sha,'parentFragmentRef':s,'relation':const('direct-structural-child'),'catalogRevision':commit,'catalogSha256':sha})
local_branch=obj({'id':{'type':'string','pattern':'^[A-Za-z][A-Za-z0-9_-]*$'},'sourceFragmentRef':s,'sourceAnchor':branch_anchor,'modality':{'enum':['necessity','obligation','prohibition','permission']},'bind':arr(local_bind,1),'when':local_ref,'unless':local_ref,'assertion':local_ref},['id','sourceFragmentRef','modality','bind','assertion'])
formalization_source=obj({'candidateId':s,'sourceRevision':commit,'sourceLocator':s,'sourceTextSha256':sha,'canonicalCandidate':s})
exclusive_group=obj({'facts':dict(arr(ident,2),uniqueItems=True),'sourceFragmentRef':s,'rationale':s})
event_declaration=obj({'id':ident,'factRef':ident,'sourceFragmentRef':s})
synthetic_temporal=obj({'id':s,'policy':const('synthetic-calendar-days-v1'),'maxDays':{'type':'integer','minimum':0,'maximum':36500},'sourceFragmentRef':s,'documentary':temporal,'startEventRef':ident,'endEventRef':ident})
specs['RuleFormalization']=obj({
 'profile':const('sbvr-typed/v3'),
 'target':obj({'ref':ident,'digest':review_digest}),
 'sourceIdentity':formalization_source,'branches':arr(local_branch,1),
 'review':obj({'status':const('pending')}),
 'claim':const('candidate-factual-observation-only'),
 'strictGate':const('blocked'),
 'limitations':dict(arr(s,1),uniqueItems=True),'questionRefs':dict(arr(ident),uniqueItems=True),
 'exclusiveGroups':arr(exclusive_group,1),'eventTypes':arr(event_declaration,1),'temporalTests':arr(synthetic_temporal,1)
},['profile','target','sourceIdentity','branches','review','claim','strictGate','limitations','questionRefs'])

meta=obj({'id':ident,'title':s,'status':{'enum':['draft','active','deprecated']}})
def artifact(kind,spec):return obj({'apiVersion':const('prd.devcomputaria/v1alpha1'),'kind':const(kind),'metadata':obj({'id':ident,'title':s,'status':const('draft')}) if kind=='RuleFormalization' else meta,'spec':spec,'links':arr(link)},['apiVersion','kind','metadata','spec'])
umbrella={'$schema':'http://json-schema.org/draft-07/schema#','$id':'https://prd.devcomputaria/schemas/artifact','$defs':{'expression':expr,'typedExpression':typed_expr,'localExpression':local_expr},'oneOf':[artifact(k,v) for k,v in specs.items()]}
# IDs are identifiers, not remotely fetched schemas; validation always loads local files.
(r/'artifact.schema.json').write_text(json.dumps(umbrella,ensure_ascii=False,indent=2)+'\n')
for k,v in specs.items():
 schema={'$schema':'http://json-schema.org/draft-07/schema#','$defs':{'expression':expr,**({'typedExpression':typed_expr} if k=='BusinessRule' else {}),**({'localExpression':local_expr} if k=='RuleFormalization' else {})},**artifact(k,v)}
 (r/(k+'.schema.json')).write_text(json.dumps(schema,ensure_ascii=False,indent=2)+'\n')
config=obj({'apiVersion':const('prd.devcomputaria/v1alpha1'),'name':s,'language':{'enum':['pt','en']},'product':s,'policies':obj({'requireCitations':{'type':'boolean'}})})
(r/'config.schema.json').write_text(json.dumps(config,indent=2)+'\n')
