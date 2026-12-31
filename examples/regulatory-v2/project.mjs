import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { execFileSync } from 'node:child_process';
import { readFileSync, readdirSync, mkdirSync, writeFileSync, cpSync, existsSync } from 'node:fs';
import { resolve, dirname, join } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { parse, stringify } from 'yaml';

export const base = fileURLToPath(new URL('.',import.meta.url));
export const pins = {lexflow:'68ef83008526d670380c155743282383bf5099f4', navigator:'d90a70467029428b11d4e0d101d40e6b4a8b9c98'};
const expected = {16:{fragments:173,candidates:165,terms:31,facts:191,questions:16,requirements:86},17:{fragments:47,candidates:35,terms:26,facts:58,questions:13,requirements:34}};
const digest = x => createHash('sha256').update(x).digest('hex');
const git = (r,p,f) => execFileSync('git',['-C',r,'show',p+':'+f],{maxBuffer:16*1024*1024});
const read = p => parse(readFileSync(p,'utf8'));
const yaml = (p,x) => {mkdirSync(dirname(p),{recursive:true});writeFileSync(p,stringify(x,{aliasDuplicateObjects:false,lineWidth:0}));};
const json = (p,x) => writeFileSync(p,JSON.stringify(x,null,2)+'\n');
const unique = a => [...new Set(a)];
export function sources(n,lexflow,navigator) {
  const semanticPath='semantic/catalogs/rc'+n+'-sbvr.yaml';
  const semanticBytes=git(lexflow,pins.lexflow,semanticPath), semantic=parse(semanticBytes.toString());
  const normativePath='normative/catalogs/rc'+n+'-normative-catalog.yaml';
  assert.equal(semantic.source.catalogPath,normativePath);
  const normativeBytes=git(lexflow,pins.lexflow,normativePath), normative=parse(normativeBytes.toString());
  assert.equal(digest(normativeBytes),semantic.source.catalogSha256);
  assert.deepEqual(semantic.source.navigator,normative.source);
  const src=normative.source;
  assert.equal(src.navigatorCommit,pins.navigator);
  const manifestBytes=git(navigator,pins.navigator,src.navigatorManifestPath), manifest=JSON.parse(manifestBytes);
  assert.equal(digest(manifestBytes),src.navigatorManifestSha256);
  assert.equal(manifest.act.number,n);assert.deepEqual(manifest.act,src.act);
  assert.deepEqual(manifest.revision,src.revision);
  const snapshotPath=join(dirname(src.navigatorManifestPath),manifest.revision.snapshotFile);
  const snapshot=git(navigator,pins.navigator,snapshotPath);
  assert.equal(digest(snapshot),manifest.revision.snapshotSha256);
  assert.equal(snapshot.length,manifest.revision.snapshotBytes);
  assert.equal(createHash('sha1').update('blob '+snapshot.length+'\0').update(snapshot).digest('hex'),manifest.revision.gitBlobSha1);
  const fragments=new Map(manifest.fragments.map(f=>[f.id,f]));
  assert.equal(fragments.size,expected[n].fragments);assert.equal(normative.clauses.length,fragments.size);
  assert.deepEqual(normative.clauses.map(c=>c.id).sort(),[...fragments.keys()].sort());
  for(const c of normative.clauses){
    const f=fragments.get(c.id);
    assert.equal(c.sourceLocator,manifest.source.documentKey+'#'+f.id);
    assert.equal(c.sourceText,f.text);
    assert.equal(digest(c.sourceText),f.sha256);
    assert.equal(c.sourceTextSha256,f.sha256);
    assert.equal(c.sourceRawBlockSha256,f.raw_block_sha256);
    assert.equal(c.parent,f.parent);
  }
  const candidates=new Map(normative.ruleCandidates.map(c=>[c.id,c]));
  assert.equal(candidates.size,expected[n].candidates);
  assert.deepEqual(semantic.formulations.map(f=>f.candidateId).sort(),[...candidates.keys()].sort());
  for(const f of semantic.formulations){
    const c=candidates.get(f.candidateId);
    assert.equal(f.sourceFragment,c.sourceFragment);
    assert.ok(fragments.has(c.sourceFragment));
    assert.deepEqual(f.ambiguityRefs,c.ambiguityRefs);
    assert.deepEqual(f.legacyRuleIds,c.legacyRuleIds);
    assert.equal(f.reviewStatus,'pending');assert.equal(f.promotion,'blocked');
    assert.deepEqual(f.scd.condition.refs,c.conditionRefs);
    assert.deepEqual(f.scd.condition.exceptionRefs,c.exceptionRefs);
  }
  assert.deepEqual(semantic.ambiguities,normative.ambiguities);
  const sourceLock={lexflow:{commit:pins.lexflow,semanticPath,semanticSha256:digest(semanticBytes),normativePath,normativeSha256:digest(normativeBytes)},navigator:{commit:pins.navigator,manifestPath:src.navigatorManifestPath,manifestSha256:digest(manifestBytes),snapshotPath,snapshotSha256:digest(snapshot),gitBlobSha1:manifest.revision.gitBlobSha1,act:manifest.act,documentKey:manifest.source.documentKey}};
  return {semantic,normative,manifest,sourceLock};
}
export function project(n,lexflow,navigator,out=base){
  const {semantic:s,normative:c,manifest:m,sourceLock}=sources(n,lexflow,navigator);
  const legacy=resolve(base,'../regulatory','rc-'+n+'-2025'), root=resolve(out,'rc-'+n+'-2025');
  assert.ok(!existsSync(root),'Projection requires an empty output directory: '+root);
  mkdirSync(root,{recursive:true});cpSync(join(legacy,'product'),join(root,'product'),{recursive:true});
  const config=read(join(legacy,'intent.config.yaml'));config.name+=' — projeção v2 (draft)';yaml(join(root,'intent.config.yaml'),config);
  const product=join(root,'product'), clauses=new Map(c.clauses.map(x=>[x.id,x]));
  const term=id=>'TERM-RC'+n+'-'+id, fact=id=>'FACT-RC'+n+'-'+id, q=id=>'Q-'+id.replace(/-A-/,'-A'), br=id=>'BR-'+id;
  const sourceIdentity=id=>({system:'lexflow',identifier:'RC'+n+'/'+id,revision:pins.lexflow});
  const artifact=(kind,id,title,spec,links=[])=>({apiVersion:'prd.devcomputaria/v1alpha1',kind,metadata:{id,title,status:'draft'},spec,...(links.length?{links}:{})});
  const add=(dir,a)=>yaml(join(product,dir,a.metadata.id+'.yaml'),a);
  for(const [id,v] of Object.entries(s.vocabulary.typedConcepts))add('vocabulary',artifact('Term',term(id),v.designation,{profile:'sbvr-typed/v2',definition:v.definition,designations:[v.designation],sourceIdentity:sourceIdentity(id)}));
  for(const [id,v] of Object.entries(s.vocabulary.typedFactTypes))add('vocabulary',artifact('FactType',fact(id),v.reading,{profile:'sbvr-typed/v2',reading:v.reading,roles:Object.entries(v.roles).map(([name,id])=>({name,conceptRef:term(id)})),sourceIdentity:sourceIdentity(id)}));
  for(const a of s.ambiguities){
    const file=join(product,'questions',q(a.id)+'.yaml');
    const old=existsSync(file)?read(file):null;
    const links=[...(old?.links??[]),...s.formulations.filter(f=>f.ambiguityRefs.includes(a.id)).map(f=>({relation:'related-to',target:br(f.candidateId)}))];
    add('questions',artifact('OpenQuestion',q(a.id),old?.metadata.title??a.id,{profile:'product-core/v1',question:a.question,blocking:true,suggestions:a.reviewAlternatives},links));
  }
  function expr(e){
    if(e.op==='fact')return {op:'fact',factRef:fact(e.fact),bindings:e.bindings};
    if(e.op==='not')return {op:e.op,operand:expr(e.operand)};
    if(e.op==='implies')return {op:e.op,antecedent:expr(e.antecedent),consequent:expr(e.consequent)};
    assert.ok(['all','any'].includes(e.op),'Unknown expression '+e.op);
    return {op:e.op,operands:e.operands.map(expr)};
  }
  const projected=[];
  for(const p of s.formulations){
    const f=p.formula,cl=clauses.get(p.sourceFragment);
    const spec={profile:'sbvr-typed/v2',statement:p.scd.scope.subjectDesignation+': '+p.scd.demand.action+' '+p.scd.demand.object,modality:p.modality,review:{status:'pending',completeness:p.formalizationStatus,limitations:p.limitations,questionRefs:p.ambiguityRefs.map(q)},applicability:{conditionText:p.scd.condition.text,conditionRefs:p.scd.condition.refs,exceptionRefs:p.scd.condition.exceptionRefs},temporal:p.temporal,scopeKind:p.scopeKind,sourceIdentity:{system:'lexflow',identifier:p.candidateId,revision:pins.lexflow,sourceLocator:cl.sourceLocator,snapshotSha256:m.revision.snapshotSha256,sourceTextSha256:cl.sourceTextSha256,navigatorRevision:pins.navigator}};
    if(f)spec.formulation={modality:p.modality,quantifiers:f.quantifiers.map(x=>({kind:x.kind,variable:x.variable,conceptRef:term(x.concept)})),assertion:expr(f.assertion),...(f.when?{when:expr(f.when)}:{}),...(f.unless?{unless:expr(f.unless)}:{})};
    const links=p.legacyRuleIds.map(id=>({relation:'related-to',target:'BR-RC'+n+'-'+id.split('-').at(-1).toUpperCase()}));
    add('rules',artifact('BusinessRule',br(p.candidateId),p.candidateId,spec,links));
    projected.push({id:br(p.candidateId),candidateId:p.candidateId,sourceFragment:p.sourceFragment,contextRefs:p.sourceContextRefs,legacyRuleIds:p.legacyRuleIds,granularity:p.granularity,scopeKind:p.scopeKind,condition:p.scd.condition,ambiguityRefs:p.ambiguityRefs,temporal:p.temporal,formalizationStatus:p.formalizationStatus,domain:cl.domain,chapter:cl.chapter});
  }
  const classification=JSON.parse(readFileSync(join(base,'classifications','rc'+n+'.json')));
  const requirements=[];
  for(const file of readdirSync(join(product,'requirements')).sort()){
    const a=read(join(product,'requirements',file)), id=a.metadata.id;
    const cls=classification[id];assert.ok(cls,'Missing classification '+id);
    assert.ok(['functional','quality','constraint'].includes(cls.category));assert.ok(cls.rationale&&cls.domains.length);
    const locators=a.spec.externalRefs.filter(x=>x.system==='bacen-navigator').map(x=>x.identifier);
    const refs=unique(locators.map(x=>{assert.ok(x.startsWith(m.source.documentKey+'#'));const id=x.split('#')[1];assert.ok(clauses.has(id));return id;}));
    const legacyIds=a.spec.externalRefs.filter(x=>x.system==='lexflow').map(x=>x.identifier);
    // Exact fragment matches only; contextual requirements retain historical links instead of becoming new obligations.
    const matching=projected.filter(x=>refs.includes(x.sourceFragment)&&x.legacyRuleIds.some(id=>legacyIds.includes(id)));
    const ambiguityRefs=unique([...refs.flatMap(r=>clauses.get(r).ambiguityRefs),...matching.flatMap(x=>x.ambiguityRefs)]);
    a.spec.category=cls.category;a.spec.attributes={...a.spec.attributes,classificationRationale:cls.rationale,domains:cls.domains.join(';'),projectionVersion:'regulatory-v2',target:'catalog-or-control'};
    a.links=[...a.links,...matching.map(x=>({relation:'governed-by',target:x.id})),...ambiguityRefs.map(id=>({relation:'related-to',target:q(id)}))];
    add('requirements',a);
    requirements.push({id,category:cls.category,rationale:cls.rationale,domains:cls.domains,sourceFragments:refs,legacyRuleIds:legacyIds,candidateIds:matching.map(x=>x.candidateId),ambiguityRefs,conditions:matching.map(x=>({candidateId:x.candidateId,...x.condition})),contextRelations:c.relations.filter(r=>refs.includes(r.from)||r.to.some(t=>refs.includes(t))),mapping:matching.length?'direct-candidate':'context-only-legacy'});
  }
  assert.deepEqual(Object.keys(classification).sort(),requirements.map(x=>x.id).sort());
  const counts={fragments:c.clauses.length,candidates:projected.length,terms:Object.keys(s.vocabulary.typedConcepts).length,facts:Object.keys(s.vocabulary.typedFactTypes).length,questions:s.ambiguities.length,requirements:requirements.length};
  assert.deepEqual(counts,expected[n]);
  const derived=JSON.parse(readFileSync(join(base,'classifications','derived.json')))[n].map(d=>{
    const match=projected.find(x=>x.candidateId===d.candidateId);assert.ok(match,'Unknown derived candidate '+d.candidateId);
    const id='REQ-'+d.candidateId+'-'+d.category.toUpperCase(), cl=clauses.get(match.sourceFragment);
    const linked=requirements.filter(r=>r.sourceFragments.includes(match.sourceFragment)&&r.legacyRuleIds.some(x=>match.legacyRuleIds.includes(x)));
    const rationale=d.category==='quality'?'Atributo de qualidade do serviço/informação regulado, não do catálogo.':'Restrição explícita do serviço ou processo regulado, não prazo de execução do catálogo.';
    const a=artifact('Requirement',id,d.statement,{profile:'reqif-core/v1',category:d.category,statement:d.statement,acceptance:[d.acceptance],attributes:{classificationRationale:rationale,domains:d.domain,projectionVersion:'regulatory-v2',target:'regulated-service-or-process'},externalRefs:[{system:'bacen-navigator',identifier:cl.sourceLocator},...match.legacyRuleIds.map(identifier=>({system:'lexflow',identifier})),{system:'lexflow-candidate',identifier:match.candidateId}]},[{relation:'governed-by',target:match.id},...linked.map(r=>({relation:'related-to',target:r.id})),...match.ambiguityRefs.map(id=>({relation:'related-to',target:q(id)}))]);
    add('requirements',a);
    return {id,category:d.category,rationale,domains:[d.domain],sourceFragments:[match.sourceFragment],legacyRuleIds:match.legacyRuleIds,candidateIds:[match.candidateId],ambiguityRefs:match.ambiguityRefs,conditions:[{candidateId:match.candidateId,...match.condition}],mapping:'derived-regulated-service',legacyRequirementIds:linked.map(r=>r.id)};
  });
  counts.derivedRequirements=derived.length;
  const fragments=c.clauses.map(x=>({id:x.id,chapter:x.chapter,domain:x.domain,chapterDomain:x.chapterDomain,classification:x.classification,modality:x.modality,modalScope:x.modalScope,conditionText:x.conditionText,surfaceConnectiveAfter:x.surfaceConnectiveAfter,sourceLocator:x.sourceLocator,sourceTextSha256:x.sourceTextSha256,sourceRawBlockSha256:x.sourceRawBlockSha256,parent:x.parent,children:x.children,ancestorScopeRefs:x.ancestorScopeRefs,legacyRuleIds:x.legacyRuleIds,candidateRuleIds:x.candidateRuleIds,ambiguityRefs:x.ambiguityRefs,sourceText:x.sourceText}));
  const listFiles=(dir,prefix='')=>readdirSync(dir,{withFileTypes:true}).sort((a,b)=>a.name.localeCompare(b.name)).flatMap(e=>e.isDirectory()?listFiles(join(dir,e.name),prefix+e.name+'/'):[prefix+e.name]);
  const artifactHashes=Object.fromEntries(listFiles(product).map(file=>[file,digest(readFileSync(join(product,file)))]));
  const scenarios=readdirSync(join(product,'behaviors')).sort().map(file=>({file,sha256:digest(readFileSync(join(product,'behaviors',file)))}));
  json(join(root,'projection-lock.json'),{schemaVersion:'regulatory-projection/v2',status:'draft',sourceLock,counts,fragments,contextRelations:c.relations,artifactHashes,candidates:projected,requirements:[...requirements,...derived],ambiguities:s.ambiguities.map(a=>({...a,prdId:q(a.id)})),vocabulary:{terms:Object.keys(s.vocabulary.typedConcepts).map(term),facts:Object.keys(s.vocabulary.typedFactTypes).map(fact)},scenarios});
  return counts;
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [lexflow,navigator,out]=process.argv.slice(2);assert.ok(lexflow&&navigator&&out,'Usage: node project.mjs LEXFLOW NAVIGATOR EMPTY_OUTPUT');
  for(const n of [16,17])console.log('RC',n,project(n,lexflow,navigator,out));
}
