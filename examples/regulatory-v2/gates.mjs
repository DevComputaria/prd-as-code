import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { resolve, join, relative, sep } from 'node:path';
import { services } from '../../dist/bootstrap.js';
import { pins, base } from './project.mjs';

export const hash=b=>createHash('sha256').update(b).digest('hex');
export const root=n=>resolve(base,'rc-'+n+'-2025');
// Independent anchor to the reviewed REG-06 tree. Change via a new source
// revision PR, never by regenerating the expected digest during a gate.
export const anchors=Object.freeze({
  16:'61cc2970e906ee298f895487d3cbfbeb4e2a45def34bff80fef278504c5f33f3',
  17:'8891be88f7b51a4e08f151c87dc1c18c167892a17a3b5d4b58c4992accb0a7d8'
});
const expected={
  16:{counts:{fragments:173,candidates:165,terms:31,facts:191,questions:16,requirements:86,derivedRequirements:11},scenarios:20,decisions:6},
  17:{counts:{fragments:47,candidates:35,terms:26,facts:58,questions:13,requirements:34,derivedRequirements:10},scenarios:10,decisions:3}
};
const sorted=xs=>[...xs].sort();
const same=(a,b,reason)=>assert.deepEqual(sorted(a),sorted(b),reason);
const sha256=/^[a-f0-9]{64}$/;
const countsBy=(xs,key)=>Object.fromEntries([...new Set(xs.map(key))].sort().map(k=>[k,xs.filter(x=>key(x)===k).length]));
export const readLock=(n,p=root(n))=>JSON.parse(readFileSync(join(p,'projection-lock.json')));
export function verifyLockAnchor(n,bytes){
  assert.equal(hash(bytes),anchors[n],'projection-lock digest differs from reviewed REG-06 anchor');
}
export function verifyFiles(n,lock,p=root(n)){
  const dir=join(p,'product');
  const walk=d=>readdirSync(d,{withFileTypes:true}).flatMap(e=>{
    assert.ok(e.isFile()||e.isDirectory(),'Unsupported file type in product: '+e.name);
    const path=join(d,e.name); return e.isDirectory()?walk(path):[relative(dir,path).split(sep).join('/')];
  });
  const actual=walk(dir);
  same(actual,Object.keys(lock.artifactHashes),'Incomplete or extra product inventory');
  for(const file of actual){
    assert.match(lock.artifactHashes[file],sha256);
    assert.equal(hash(readFileSync(join(dir,file))),lock.artifactHashes[file],'Artifact digest mismatch: '+file);
  }
  for(const s of lock.scenarios)assert.equal(lock.artifactHashes['behaviors/'+s.file],s.sha256,'Scenario file digest mismatch');
}
export function verifyProjection(n,lock,model){
  assert.ok(expected[n],'Unknown resolution');
  assert.deepEqual(lock.counts,expected[n].counts,'Incorrect lock counts');
  assert.equal(lock.status,'draft');assert.equal(lock.schemaVersion,'regulatory-projection/v2');
  assert.equal(lock.sourceLock.lexflow.commit,pins.lexflow);assert.equal(lock.sourceLock.navigator.commit,pins.navigator);
  assert.equal(lock.sourceLock.navigator.act.number,n);
  for(const x of [lock.sourceLock.lexflow.semanticSha256,lock.sourceLock.lexflow.normativeSha256,lock.sourceLock.navigator.manifestSha256,lock.sourceLock.navigator.snapshotSha256])assert.match(x,sha256);
  assert.ok(!model.diagnostics.some(d=>d.severity==='error'),'Compiler diagnosed invalid model');
  const byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a.artifact]));
  assert.equal(byId.size,model.artifacts.length);
  assert.ok([...byId.values()].every(a=>a.metadata.status==='draft'&&a.kind!=='Evidence'));
  const fragments=new Map(lock.fragments.map(f=>[f.id,f]));
  assert.equal(fragments.size,n===16?173:47);assert.equal(lock.fragments.length,fragments.size,'Duplicate fragment ID');
  assert.equal(new Set(lock.candidates.map(c=>c.candidateId)).size,lock.candidates.length,'Duplicate candidate ID');
  for(const f of fragments.values()){
    assert.equal(hash(f.sourceText),f.sourceTextSha256);
    assert.equal(f.sourceLocator,lock.sourceLock.navigator.documentKey+'#'+f.id);
    for(const ref of [...f.children,...f.ancestorScopeRefs,...(f.parent?[f.parent]:[])])assert.ok(fragments.has(ref),'Unknown source fragment '+ref);
    if(f.parent)assert.ok(fragments.get(f.parent).children.includes(f.id),'Parent relation not reciprocal');
    for(const child of f.children)assert.equal(fragments.get(child).parent,f.id,'Child relation not reciprocal');
    for(const cid of f.candidateRuleIds)assert.ok(lock.candidates.some(c=>c.candidateId===cid&&c.sourceFragment===f.id),'Unmapped candidate from fragment '+f.id);
    for(const id of f.ambiguityRefs)assert.ok(lock.ambiguities.some(q=>q.id===id),'Unmapped ambiguity '+id);
    assert.match(f.sourceRawBlockSha256,sha256);
  }
  for(const r of lock.contextRelations){
    assert.ok(fragments.has(r.from),'Relation source missing');assert.ok(r.to.length>0);
    for(const to of r.to)assert.ok(fragments.has(to),'Relation target missing '+to);
    assert.equal(r.reviewStatus,'pending');
  }
  for(const a of byId.values())for(const link of a.links??[])assert.ok(byId.has(link.target.split('#')[0]),'Dangling artifact link '+link.target);
  const typed=[...byId.values()].filter(a=>a.kind==='BusinessRule'&&a.spec.profile==='sbvr-typed/v2');
  assert.equal(typed.length,n===16?165:35);
  assert.deepEqual(typed.map(a=>a.metadata.id).sort(),lock.candidates.map(c=>c.id).sort());
  for(const c of lock.candidates){
    const a=byId.get(c.id), f=fragments.get(c.sourceFragment);
    assert.ok(f);assert.ok(f.candidateRuleIds.includes(c.candidateId));
    assert.equal(a.spec.sourceIdentity.identifier,c.candidateId);
    assert.equal(a.spec.sourceIdentity.revision,pins.lexflow);
    assert.equal(a.spec.sourceIdentity.navigatorRevision,pins.navigator);
    assert.equal(a.spec.sourceIdentity.sourceLocator,f.sourceLocator);
    assert.equal(a.spec.sourceIdentity.sourceTextSha256,f.sourceTextSha256);
    assert.equal(a.spec.sourceIdentity.snapshotSha256,lock.sourceLock.navigator.snapshotSha256);
    assert.equal(a.spec.review.status,'pending');
    assert.equal(a.spec.review.completeness,c.formalizationStatus);
    assert.equal(a.spec.scopeKind,c.scopeKind);
    assert.equal(Boolean(a.spec.formulation),c.formalizationStatus!=='review-required','Missing typed formulation or false formulation');
    for(const l of c.legacyRuleIds)assert.ok(a.links?.some(x=>x.relation==='related-to'&&x.target==='BR-RC'+n+'-'+l.split('-').at(-1).toUpperCase()),'Missing legacy rule crosswalk');
    for(const t of a.spec.temporal){
      assert.ok(fragments.has(t.evidenceFragment),'Temporal evidence fragment missing');
      assert.ok(t.event&&t.note,'Temporal event or note missing');
    }
    assert.deepEqual(a.spec.applicability,{conditionText:c.condition.text,conditionRefs:c.condition.refs,exceptionRefs:c.condition.exceptionRefs});
    assert.deepEqual(a.spec.temporal,c.temporal);
    for(const id of [...c.contextRefs,...c.condition.refs,...c.condition.exceptionRefs])assert.ok(fragments.has(id),id);
  }
  const questions=[...byId.values()].filter(a=>a.kind==='OpenQuestion');
  assert.equal(questions.length,n===16?16:13);
  assert.deepEqual(questions.map(a=>a.metadata.id).sort(),lock.ambiguities.map(a=>a.prdId).sort());
  for(const q of lock.ambiguities){
    const a=byId.get(q.prdId);assert.equal(a.spec.blocking,true);assert.equal(q.reviewStatus,'pending');
    assert.equal(q.blockingReview,true);assert.equal(q.resolution,null);assert.equal(q.assignedReviewer,null);
    assert.equal(a.spec.question,q.question);assert.deepEqual(a.spec.suggestions,q.reviewAlternatives);
    for(const f of q.fragmentRefs)assert.ok(fragments.has(f),'Missing ambiguity source');
    assert.ok(q.reviewRole&&q.impact&&q.reviewAlternatives.length,'Missing human review context');
  }
  for(const c of lock.candidates)assert.deepEqual(byId.get(c.id).spec.review.questionRefs,c.ambiguityRefs.map(id=>lock.ambiguities.find(q=>q.id===id).prdId));
  for(const [kind,ids] of [['Term',lock.vocabulary.terms],['FactType',lock.vocabulary.facts]])assert.deepEqual([...byId.values()].filter(a=>a.kind===kind&&a.spec.profile==='sbvr-typed/v2').map(a=>a.metadata.id).sort(),ids.slice().sort());
  const requirements=[...byId.values()].filter(a=>a.kind==='Requirement');
  assert.equal(requirements.length,n===16?97:44);
  assert.deepEqual(requirements.map(x=>x.metadata.id).sort(),lock.requirements.map(x=>x.id).sort());
  for(const r of lock.requirements){
    const a=byId.get(r.id);
    assert.equal(a.spec.category,r.category);assert.ok(r.rationale&&r.domains.length);
    assert.equal(a.spec.attributes.classificationRationale,r.rationale);
    assert.equal(a.spec.attributes.target,r.mapping==='derived-regulated-service'?'regulated-service-or-process':'catalog-or-control');
    const refs=a.spec.externalRefs??[];
    same(refs.filter(x=>x.system==='bacen-navigator').map(x=>x.identifier),r.sourceFragments.map(id=>fragments.get(id)?.sourceLocator),'Requirement source locator mismatch');
    same(refs.filter(x=>x.system==='lexflow').map(x=>x.identifier),r.legacyRuleIds,'Requirement legacy source mismatch');
    assert.equal(r.mapping==='context-only-legacy',r.candidateIds.length===0,'Incorrect context-only classification');
    const conditions=r.candidateIds.map(id=>{const cand=lock.candidates.find(x=>x.candidateId===id);assert.ok(cand,'Unmapped requirement candidate');return {candidateId:id,...cand.condition};});
    assert.deepEqual(r.conditions,conditions,'Requirement condition coverage mismatch');
    assert.equal(a.spec.attributes.domains,r.domains.join(';'));
    assert.ok(r.sourceFragments.length);for(const id of r.sourceFragments)assert.ok(fragments.has(id));
    for(const id of r.candidateIds){const c=lock.candidates.find(x=>x.candidateId===id);assert.ok(c&&r.sourceFragments.includes(c.sourceFragment));assert.ok(a.links.some(l=>l.relation==='governed-by'&&l.target===c.id));}
    for(const id of r.ambiguityRefs)assert.ok(a.links.some(l=>l.target===lock.ambiguities.find(q=>q.id===id).prdId));
  }
  assert.deepEqual([...new Set(requirements.map(x=>x.spec.category))].sort(),['constraint','functional','quality']);
  assert.equal(model.scenarios.length,expected[n].scenarios);
  assert.equal(model.artifacts.filter(a=>a.artifact.kind==='Decision').length,expected[n].decisions);
}

/** Execute the actual PRD decision engine. Tags describe scope, not execution of Gherkin or the regulated service. */
const outcomeClass={
  CONDICAO_ATENDIDA:'no-divergence-in-modelled-slice',
  CONDICAO_ATENDIDA_NO_RECORTE:'no-divergence-in-modelled-slice',
  SEM_VEDACAO_NESTE_RECORTE:'no-divergence-in-modelled-slice',
  CONDICAO_DOCUMENTADA:'no-divergence-in-modelled-slice',
  REGISTRAR_SEM_INDICIO:'no-divergence-in-modelled-slice',
  CONDICAO_NAO_ATENDIDA:'divergence-or-priority',
  VEDACAO_IDENTIFICADA:'divergence-or-priority',
  REVISAO_PRIORITARIA:'divergence-or-priority',
  REVISAR_DIVERGENCIA:'divergence-or-priority',
  REVISAR_ATRASO:'divergence-or-priority',
  REVISAR_EVIDENCIA:'inconclusive-review',
  REVISAR_AMBIGUIDADE:'inconclusive-review'
};
export function verifyCases(n,model,run){
  assert.ok(run.passed,'Decision model execution failed');
  assert.equal(run.tests.length,expected[n].scenarios);
  assert.deepEqual(run.unboundScenarios,[],'Unbound scenario');
  same(run.tests.map(t=>t.scenario),model.scenarios.map(s=>s.id),'Decision/scenario is not one to one');
  const artifacts=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const cases=run.tests.map(t=>{
    const d=artifacts.get(t.decision);
    const scene=model.scenarios.find(s=>s.id===t.scenario);
    const declared=d.artifact.spec.cases.find(c=>c.id===t.id);
    assert.ok(scene&&declared&&t.passed,'Missing decision case or result');
    assert.equal(declared.scenario,scene.id);
    assert.equal(t.digest,d.digest);assert.deepEqual(t.expected,declared.expected);assert.deepEqual(t.actual,declared.expected);
    const requirementIds=scene.tags.filter(x=>x.startsWith('@requirement_')).map(x=>x.slice(13));
    const legacyRuleIds=scene.tags.filter(x=>x.startsWith('@rule_')).map(x=>x.slice(6));
    assert.ok(requirementIds.length>0&&legacyRuleIds.length>0,'Missing scope tags');
    same(requirementIds,d.artifact.links.filter(l=>l.relation==='satisfies').map(l=>l.target),'Scenario/decision requirement mismatch');
    same(legacyRuleIds,d.artifact.links.filter(l=>l.relation==='governed-by').map(l=>l.target),'Scenario/decision rule mismatch');
    for(const id of [...requirementIds,...legacyRuleIds])assert.ok(artifacts.has(id),'Unknown scenario target');
    const outcome=outcomeClass[t.actual];assert.ok(outcome,'Unexpected decision outcome; no silent approval');
    return {...t,outcomeClass:outcome,scenarioFile:scene.file,scenarioLine:scene.line,requirementIds,legacyRuleIds,declaredInput:declared.input};
  });
  for(const d of new Set(cases.map(x=>x.decision)))same([...new Set(cases.filter(c=>c.decision===d).map(c=>c.outcomeClass))],['no-divergence-in-modelled-slice','divergence-or-priority','inconclusive-review'],'Missing positive/negative/inconclusive case: '+d);
  return cases;
}

export function inspectModule(n,p=root(n)){
  const lockBytes=readFileSync(join(p,'projection-lock.json')),lock=JSON.parse(lockBytes);
  verifyLockAnchor(n,lockBytes);
  verifyFiles(n,lock,p);
  const service=services(p),{valid,model}=service.validate(false);
  assert.equal(valid,true,'Native compiler validation failed');
  verifyProjection(n,lock,model);
  assert.equal(service.validate(true).valid,false,'Draft unexpectedly passed strict');
  assert.ok(model.diagnostics.some(d=>d.code==='SBVR_REVIEW_PENDING')&&model.diagnostics.some(d=>d.code==='OPEN_QUESTION'),'Missing strict review diagnostics');
  const cases=verifyCases(n,model,service.testModel(model));
  const reqTested=new Set(cases.flatMap(c=>c.requirementIds));
  const historicalRulesTested=new Set(cases.flatMap(c=>c.legacyRuleIds));
  const requirements=lock.requirements.map(r=>({...r,modelCases:cases.filter(c=>c.requirementIds.includes(r.id)).map(c=>c.id),operationalEvidence:'not-collected'}));
  return {
    resolution:n, status:'model-validated-review-blocked', modelBaseline:model.baseline, lockSha256:hash(lockBytes), sourceLock:lock.sourceLock,
    inventory:{...lock.counts,allArtifacts:model.artifacts.length,requirementsByCategory:countsBy(lock.requirements,r=>r.category),
      fragmentsByChapter:countsBy(lock.fragments,f=>f.chapter?.id??'sem-capitulo'), fragmentsByClassification:countsBy(lock.fragments,f=>f.classification),
      candidateFormalization:countsBy(lock.candidates,c=>c.formalizationStatus),
      candidatesWithCondition:lock.candidates.filter(c=>c.condition.text||c.condition.refs.length).length,
      candidatesWithExceptions:lock.candidates.filter(c=>c.condition.exceptionRefs.length).length,
      temporalRecords:lock.candidates.flatMap(c=>c.temporal).length,contextOnlyRequirements:lock.requirements.filter(r=>r.mapping==='context-only-legacy').length},
    gates:{lockAnchor:'passed',exactFileInventory:'passed',sourceFragmentIntegrity:'passed',traceability:'passed',nativeCompilation:'passed',historicalDecisionCases:'passed',strictReview:'blocked',operationalCompliance:'not-assessed'},
    diagnostics:countsBy(model.diagnostics,d=>d.code), reviewQueue:lock.ambiguities.map(q=>({id:q.id,question:q.question,impact:q.impact,fragmentRefs:q.fragmentRefs,reviewRole:q.reviewRole,status:q.reviewStatus})),
    decisionModel:{scope:'Executed PRD decision cases only; Gherkin steps, service code and regulatory compliance were not executed.',passed:cases.length,total:cases.length,
      directRequirementCoverage:{tested:reqTested.size,total:requirements.length,notTested:requirements.length-reqTested.size},
      historicalRuleCoverage:{tested:historicalRulesTested.size,total:model.artifacts.filter(a=>a.artifact.kind==='BusinessRule'&&a.artifact.spec.profile==='sbvr-core/v1').length},
      typedRulesExecuted:0,outcomes:countsBy(cases,c=>c.outcomeClass),cases},
    requirements, operationalEvidence:{count:0,status:'not-collected',reason:'No regulated-service execution evidence supplied; a decision model result is not an Evidence artifact proving compliance.'}
  };
}
