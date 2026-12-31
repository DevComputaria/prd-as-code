import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { services } from '../../dist/bootstrap.js';

const base = fileURLToPath(new URL('.', import.meta.url));
const specs = {
  16: { count: 81, articles: 25, ambiguityCount: 10, fragments: 173, key: '2025/normativos_52766' },
  17: { count: 36, articles: 14, ambiguityCount: 9, fragments: 47, key: '2025/normativos_52767' },
};
export function verifyModule(number, catalog, model) {
  const spec = specs[number];
  assert.ok(spec, 'Unknown resolution');
  assert.equal(catalog.schemaVersion, 'regulatory-module/v2');
  assert.equal(catalog.status, 'draft');
  assert.equal(catalog.act.number, number);
  assert.equal(catalog.act.date, '2025-11-28');
  assert.equal(catalog.navigator.documentKey, spec.key);
  assert.match(catalog.navigator.revision, /^[a-f0-9]{40}$/);
  assert.match(catalog.navigator.gitBlobSha1, /^[a-f0-9]{40}$/);
  assert.match(catalog.lexflow.revision, /^[a-f0-9]{40}$/);
  assert.equal(catalog.rules.length, spec.count);
  const expected = Array.from({ length: spec.count }, (_, i) => `bcb-rc-${number}-r${String(i + 1).padStart(2, '0')}`);
  assert.deepEqual(catalog.rules.map(r => r.ruleId).sort(), expected);
  const arts = new Set(catalog.rules.map(r => Number(r.article.match(/Art\.\s*(\d+)/i)?.[1])));
  assert.deepEqual([...arts].sort((a,b) => a-b), Array.from({length:spec.articles},(_,i)=>i+1));
  const all = new Map(model.artifacts.map(a => [a.artifact.metadata.id, a.artifact]));
  assert.equal(all.size, model.artifacts.length, 'Duplicate product IDs');
  assert.ok(model.artifacts.every(a => a.artifact.metadata.status === 'draft'), 'Never activate regulatory drafts automatically');
  assert.ok(model.artifacts.every(a => a.artifact.kind !== 'Evidence'), 'No execution evidence in a static regulatory model');
  const linked = (from, to, rel) => model.edges.some(e => e.from === from && e.to === to && e.relation === rel);
  const mappedRules = new Set(), mappedRequirements = new Set(), mappedDecisions = new Set(), mappedQuestions = new Set();
  const mappingKinds = {}, nonRequirement = [];
  const ambiguityIds = new Set();
  for (const r of catalog.rules) {
    assert.equal(r.sourcePath, `bcb-rc-${number}-28-11-2025/sbvr/${r.ruleId}.yaml`);
    assert.match(r.sha256, /^[a-f0-9]{64}$/);
    assert.ok(['obrigado','proibido','permitido'].includes(r.modality));
    assert.ok(['scope-definition','normative-control','governance-transition'].includes(r.mappingKind), r.ruleId + ': invalid mappingKind');
    mappingKinds[r.mappingKind] = (mappingKinds[r.mappingKind] ?? 0) + 1;
    assert.equal(r.status, 'draft-modeled');
    assert.equal(r.reviewStatus, 'pending');
    assert.equal(new Set(r.prdIds).size, r.prdIds.length, r.ruleId + ': duplicate mappings');
    const brId = `BR-RC${number}-${r.ruleId.split('-').at(-1).toUpperCase()}`;
    assert.equal(r.prdIds[0], brId, r.ruleId + ': missing primary BusinessRule');
    const entries = r.prdIds.map(id => {
      assert.ok(id.startsWith('BR-RC'+number+'-') || !id.startsWith('BR-'), 'Wrong-resolution BusinessRule');
      const a = all.get(id); assert.ok(a, r.ruleId + ': local target missing ' + id); return a;
    });
    assert.equal(entries[0].kind, 'BusinessRule');
    const ruleMappings = entries.filter(a=>a.kind==='BusinessRule');
    assert.equal(ruleMappings.length,1, r.ruleId + ': exactly one primary BusinessRule expected');
    mappedRules.add(brId);
    const reqs = entries.filter(a => a.kind === 'Requirement');
    if (!reqs.length) {
      assert.ok(typeof r.noRequirementReason === 'string' && r.noRequirementReason.trim().length > 0, r.ruleId + ': omitted requirement must be explained');
      nonRequirement.push(r.ruleId);
    }
    for (const req of reqs) {
      const id = req.metadata.id;
      mappedRequirements.add(id);
      assert.ok(linked(id, brId, 'governed-by'), id + ': missing governed-by');
      assert.ok(req.spec.externalRefs?.some(e => e.system === 'lexflow' && e.identifier === r.ruleId), id + ': missing LexFlow provenance');
      assert.ok(req.spec.externalRefs?.some(e => e.system === 'bacen-navigator' && (e.identifier === spec.key || e.identifier.startsWith(spec.key+'#'))), id + ': missing Navigator provenance');
      assert.ok(req.spec.acceptance?.length, id + ': missing acceptance criteria');
    }
    for (const d of entries.filter(a => a.kind === 'Decision')) {
      mappedDecisions.add(d.metadata.id);
      assert.ok(linked(d.metadata.id, brId, 'governed-by'), d.metadata.id + ': missing rule edge');
      assert.ok(d.spec.cases.length > 0 && d.spec.cases.every(c=>c.scenario), d.metadata.id + ': each regulatory case must be scenario-bound');
    }
    for (const a of r.ambiguityIds) {
      ambiguityIds.add(a);
      const qId = `Q-RC${number}-${a.replace('-', '')}`;
      assert.ok(r.prdIds.includes(qId), r.ruleId + ': missing ambiguity mapping ' + a);
      const q = all.get(qId);
      assert.equal(q?.kind,'OpenQuestion');
      assert.equal(q.spec.blocking,true, qId + ': ambiguity must block approval');
      assert.ok(linked(qId,brId,'related-to'), qId + ': missing rule relation');
      mappedQuestions.add(qId);
    }
    for (const q of entries.filter(a=>a.kind==='OpenQuestion')) mappedQuestions.add(q.metadata.id);
  }
  assert.equal(ambiguityIds.size,spec.ambiguityCount);
  for (const [kind,set] of [['BusinessRule',mappedRules], ['Requirement',mappedRequirements], ['Decision',mappedDecisions], ['OpenQuestion',mappedQuestions]]) {
    assert.deepEqual([...set].sort(),[...all.values()].filter(a=>a.kind===kind).map(a=>a.metadata.id).sort(),kind + ': unmapped product artifacts');
  }
  const unsupported = model.diagnostics.filter(d=>d.severity==='unsupported');
  assert.ok(unsupported.some(d=>d.code==='NARRATIVE_RULE'), 'Unformalized rules must remain explicit');
  assert.ok(unsupported.some(d=>d.code==='OPEN_QUESTION'), 'Open regulatory questions must remain explicit');
  assert.equal(model.diagnostics.filter(d=>d.severity==='error').length,0);
  return {
    resolution:number,
    sourceRules:spec.count,
    sourceArticles:spec.articles,
    mappedRules:mappedRules.size,
    requirements:mappedRequirements.size,
    rulesWithoutProductRequirement:nonRequirement.length,
    decisions:mappedDecisions.size,
    openQuestions:mappedQuestions.size,
    sourceAmbiguities:ambiguityIds.size,
    scenarios:model.scenarios.length,
    narrativeOnlyRules:unsupported.filter(d=>d.code==='NARRATIVE_RULE').length,
    strictApprovalBlocked:true,
    mappingKinds,
    noRequirementRuleIds:nonRequirement,
  };
}
export function verifyStructuralCoverage(number, coverage, catalog, model) {
  const spec=specs[number];
  assert.equal(coverage.schemaVersion,'regulatory-coverage/v1');
  assert.equal(coverage.status,'draft');
  assert.equal(coverage.structuredSource.revision,catalog.lexflow.revision);
  assert.equal(coverage.structuredSource.path,catalog.lexflow.structuredPath);
  assert.match(coverage.structuredSource.sha256,/^[a-f0-9]{64}$/);
  assert.equal(coverage.articleCount,spec.articles);
  assert.equal(coverage.fragmentCount,spec.fragments);
  assert.equal(coverage.fragments.length,spec.fragments);
  const byFragment=new Map(coverage.fragments.map(f=>[f.fragment,f]));
  assert.equal(byFragment.size,spec.fragments);
  const knownRules=new Set(catalog.rules.map(r=>r.ruleId));
  const byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a.artifact]));
  const coverageKinds={};
  const sourceGaps=[];
  const mappedRules=new Set();
  for (const f of coverage.fragments) {
    assert.match(f.fragment,/^art-[0-9]+-(?:caput|par-[A-Za-z0-9]+|inc-[A-Za-z0-9]+)(?:-(?:inc|al|item)-[A-Za-z0-9]+)*$/);
    assert.match(f.sha256,/^[a-f0-9]{64}$/);
    coverageKinds[f.coverage]=(coverageKinds[f.coverage]??0)+1;
    for (const id of f.prdIds??[]) assert.ok(byId.has(id),f.fragment+': missing local artifact '+id);
    for (const id of f.ruleIds??[]) {assert.ok(knownRules.has(id),f.fragment+': missing rule '+id);mappedRules.add(id);}
    if (['lexflow-rule','lexflow-grouped'].includes(f.coverage)) {
      assert.ok(f.ruleIds?.length>0,f.fragment+': missing rule mapping');
    } else if (f.coverage==='term') {
      assert.ok(f.prdIds?.some(id=>byId.get(id)?.kind==='Term'),f.fragment+': missing term');
    } else if (f.coverage==='context-for-fragments') {
      const prefix=f.fragment.endsWith('-caput')?f.fragment.slice(0,-6):f.fragment;
      assert.ok(f.childFragments?.length>0,f.fragment+': missing children');
      for (const child of f.childFragments) assert.ok(byFragment.has(child)&&child.startsWith(prefix+'-')&&child!==f.fragment,f.fragment+': invalid child '+child);
    } else if (f.coverage==='source-gap') {
      assert.ok(typeof f.reason==='string'&&f.reason.trim(),f.fragment+': source gap requires reason');
      sourceGaps.push(f.fragment);
    } else if (f.coverage==='source-only') {
      assert.ok(f.prdIds?.length>0,f.fragment+': missing source-only proposal');
    } else throw Error(f.fragment+': unknown coverage '+f.coverage);
  }
  // An external reference to the correct act but the wrong fragment is not a
  // verified linkage. Check each requirement against the structural mapping.
  for (const a of byId.values()) {
    if (a.kind!=='Requirement') continue;
    const lex=a.spec.externalRefs?.filter(e=>e.system==='lexflow')??[];
    const nav=a.spec.externalRefs?.filter(e=>e.system==='bacen-navigator')??[];
    assert.equal(lex.length,1,a.metadata.id+': expected one LexFlow rule');
    assert.ok(nav.length>0,a.metadata.id+': expected Navigator fragment(s)');
    for (const ref of nav) {
      const [key,fragment,...rest]=ref.identifier.split('#');
      assert.equal(key,spec.key,a.metadata.id+': wrong act key');
      assert.ok(fragment&&rest.length===0,a.metadata.id+': requires precise fragment');
      const f=byFragment.get(fragment);
      assert.ok(f&&(f.ruleIds?.includes(lex[0].identifier)||f.prdIds?.includes(a.metadata.id)),a.metadata.id+': wrong fragment mapping '+fragment);
    }
  }
  assert.deepEqual([...mappedRules].sort(),[...knownRules].sort(),'Structural map must reference every LexFlow rule');
  return {structuredFragments:spec.fragments,coverageKinds,sourceGaps};
}
export function inspectModule(number) {
  const root=resolve(base,`rc-${number}-2025`);
  const catalog=JSON.parse(readFileSync(resolve(root,'regulatory-catalog.json'),'utf8'));
  const s=services(root);
  const validated=s.validate();
  assert.equal(validated.valid,true,JSON.stringify(validated.model.diagnostics));
  const summary=verifyModule(number,catalog,validated.model);
  const coverage=JSON.parse(readFileSync(resolve(root,'structural-coverage.json'),'utf8'));
  const structural=verifyStructuralCoverage(number,coverage,catalog,validated.model);
  assert.equal(s.validate(true).valid,false,'Strict approval should remain blocked');
  const t=s.test();
  assert.ok(t.passed && t.tests.length>0,'Decision-model cases must pass');
  assert.deepEqual(t.unboundScenarios,[],'Gherkin scenarios must be decision-bound');
  return {...summary,...structural,decisionCases:t.tests.length,decisionCasesPassed:t.tests.filter(c=>c.passed).length,scope:'draft model and structural/decision checks, not legal compliance or application execution'};
}
if (process.argv[1] && import.meta.url === pathToFileURL(resolve(process.argv[1])).href) {
  try { console.log(JSON.stringify([inspectModule(16),inspectModule(17)],null,2)); }
  catch (e) {console.error('Regulatory model verification failed:',e.message);process.exitCode=1;}
}
