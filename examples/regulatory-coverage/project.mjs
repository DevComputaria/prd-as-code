import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {readFileSync,readdirSync,writeFileSync,mkdirSync,cpSync,existsSync,mkdtempSync,rmSync,realpathSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve,dirname,relative,sep,isAbsolute} from 'node:path';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {services} from '../../dist/bootstrap.js';
import {analyzeDecision,evaluateDecision} from '../../dist/domain/decisions.js';
import {hash,readLock} from '../regulatory-v2/gates.mjs';
import {materialize as reg12} from '../regulatory-refinement/project.mjs';

const work=fileURLToPath(new URL('.',import.meta.url));
export const sourcePin=Object.freeze({repository:'DevComputaria/LexFlow',revision:'a1b0c0ec02545cfa660f90d65aea3251524c88a6',lockPath:'naming/naming-lock.json',lockSha256:'9ec947ce0a2d10dbecdd8f033735f9e968e49987c31c87a5531452b0afccf52b'});
const json=x=>JSON.stringify(x,null,2)+'\n',compact=x=>JSON.stringify(x)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0});
const fromJson=b=>JSON.parse(b.toString()),read=f=>readFileSync(join(work,f)),same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
const git=(repo,rev,path)=>execFileSync('git',['-C',repo,'show',rev+':'+path],{maxBuffer:16*1024*1024});
const expected={16:{requirements:97,historical:6,newRequirements:20,newCases:107,oldCases:20},17:{requirements:44,historical:3,newRequirements:17,newCases:85,oldCases:10}};
const prefixes={Decision:'DEC',Requirement:'REQ',BusinessRule:'BR',Term:'TERM',FactType:'FACT',OpenQuestion:'Q',ReviewRecord:'REV'};
const kinds={Decision:'decisao',Requirement:'requisito',BusinessRule:'regra',Term:'termo',FactType:'fato',OpenQuestion:'questao',ReviewRecord:'revisao'};
const OUTPUTS=['RECORTE_DOCUMENTADO','REVISAR_DIVERGENCIA','REVISAR_EVIDENCIA'];
const slug=(text,max=56)=>{
  const s=text.normalize('NFKD').replace(/[^\x00-\x7F]/g,'').toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-+|-+$/g,'').slice(0,max).replace(/-+$/,'');
  assert.ok(s,'Empty semantic slug');return s;
};
export function scope(refs){
  if(!refs.length)return 'geral';if(refs.length>1)return 'multidispositivo';
  assert.match(refs[0].toLowerCase(),/^(?:art|anexo|item|capitulo|secao|titulo)-[a-z0-9]+(?:-[a-z0-9]+)*$/);
  return refs[0].toLowerCase().replace(/(?<=-)([0-9]+)(?=-|$)/g,m=>m.padStart(3,'0'));
}
export function actKey(a,g){
  const typ=Object.entries(g.actTypes).find(([,v])=>v===a.type)?.[0];
  assert.ok(typ&&Number.isInteger(a.number)&&a.number>0&&Number.isInteger(a.actYear)&&a.actYear>=1000&&a.actYear<=9999);
  assert.ok(a.issuers.length&&new Set(a.issuers).size===a.issuers.length);
  return [slug(a.jurisdiction),...a.issuers.map(x=>slug(x)),typ,a.actYear,String(a.number).padStart(g.rules.numberMinimumWidth,'0')].join('-');
}
export function canonical(act,refs,kind,purpose,namespace,id,g){
  assert.ok(Object.hasOwn(g.kinds,kind)&&namespace&&id&&!namespace.includes('\n')&&!id.includes('\n'));
  return [actKey(act,g),scope(refs),kind,slug(purpose,g.rules.purposeMaximumLength),hash(namespace+'\n'+id).slice(0,g.rules.stableKeyLength)].join('--');
}
export function readContract(repo){
  const lockBytes=read('source/naming-lock.json');assert.equal(hash(lockBytes),sourcePin.lockSha256,'Naming lock digest');
  const lock=fromJson(lockBytes),gBytes=read('source/glossary.json'),g=fromJson(gBytes);
  assert.equal(hash(gBytes),lock.glossarySha256);assert.equal(g.schemaVersion,'regulatory-naming/v1');assert.equal(lock.schemaVersion,'regulatory-naming-lock/v1');
  if(repo){assert.deepEqual(git(repo,sourcePin.revision,sourcePin.lockPath),lockBytes);assert.deepEqual(git(repo,sourcePin.revision,'naming/glossary.json'),gBytes);}
  const indexes=new Map();
  for(const r of lock.resolutions){
    const b=read('source/'+r.path.split('/').at(-1));assert.equal(hash(b),r.sha256);
    if(repo)assert.deepEqual(git(repo,sourcePin.revision,r.path),b);
    const x=fromJson(b);assert.equal(x.entries.length,r.total);assert.equal(x.actKey,actKey(x.act,g));
    assert.equal(new Set(x.entries.map(e=>e.canonicalName)).size,r.total);
    for(const e of x.entries)assert.equal(e.canonicalName,canonical(x.act,e.fragmentRefs,e.kind,e.purpose,e.namespace,e.originalId,g),'Cross-language naming mismatch');
    indexes.set(r.resolution,{...x,byId:new Map(x.entries.map(e=>[e.originalId,e]))});
  }
  return {g,lock,indexes};
}
const productKinds=Object.keys(kinds);
export function requirementContract(a,record,byId,fragments){
  assert.equal(a.kind,'Requirement');assert.equal(a.metadata.id,record.id);assert.equal(a.metadata.status,'draft');
  assert.equal(a.spec.category,record.category,'Requirement category changed');
  assert.ok(a.spec.statement.trim()&&a.spec.acceptance.length&&a.spec.acceptance.every(x=>typeof x==='string'&&x.trim()));
  assert.equal(new Set(a.spec.acceptance).size,a.spec.acceptance.length,'Duplicate acceptance');
  const refs=a.spec.externalRefs??[];
  same(refs.filter(x=>x.system==='bacen-navigator').map(x=>x.identifier),record.sourceFragments.map(id=>fragments.get(id).sourceLocator));
  same(refs.filter(x=>x.system==='lexflow').map(x=>x.identifier),record.legacyRuleIds);
  const governed=new Set(a.links.filter(l=>l.relation==='governed-by').map(l=>l.target));
  same(governed,[...(record.mapping==='derived-regulated-service'?[]:record.legacyRuleIds.map(id=>'BR-RC'+id.split('-')[2]+'-'+id.split('-').at(-1).toUpperCase())),...record.candidateIds.map(id=>'BR-'+id)]);
  for(const id of governed)assert.equal(byId.get(id)?.artifact.kind,'BusinessRule');
  for(const q of record.ambiguityRefs){
    const id='Q-'+q.replace('-A-','-A');assert.ok(a.links.some(x=>x.target===id));assert.equal(byId.get(id)?.artifact.kind,'OpenQuestion');
  }
  return {id:record.id,category:record.category,acceptanceCount:a.spec.acceptance.length,sourceFragments:record.sourceFragments,governedBy:[...governed].sort(),status:'verified-specification-contract'};
}
export function structural(n,model,lock){
  const byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a])),fragments=new Map(lock.fragments.map(f=>[f.id,f]));
  const rows=[];
  for(const r of lock.requirements){
    const a=byId.get(r.id).artifact;
    const result=requirementContract(a,r,byId,fragments);
    // One independently observable integrity mutation per requirement.
    const invalid=structuredClone(a);invalid.spec.category=r.category==='functional'?'constraint':'functional';
    assert.throws(()=>requirementContract(invalid,r,byId,fragments),/Requirement category changed/);
    rows.push({...result,negativeMutation:'category-drift-rejected'});
  }
  assert.equal(rows.length,expected[n].requirements);return rows;
}
export function projectCases(n,contract,base,lock,source,{counts=expected[n],namespace='prd-reg13'}={}){
  const e=counts,idx=contract.indexes.get(n),g=contract.g,byId=new Map(base.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const historical=new Set(base.scenarios.flatMap(s=>s.tags.filter(t=>t.startsWith('@requirement_')).map(t=>t.slice(13))));
  assert.equal(historical.size,e.historical);
  const byReq=new Map(lock.requirements.map(r=>[r.id,r]));
  assert.equal(source.length,e.newRequirements);assert.equal(new Set(source.map(r=>r.requirementId)).size,source.length);
  const changes=[],identities=new Map(),coverage=[];
  function native(kind,prefix,purpose,refs,key){
    const name=canonical(idx.act,refs,kind,purpose,namespace,key,g),id=prefix+'-'+name;
    assert.ok(!identities.has(id),'Duplicate new semantic ID');identities.set(id,{identityKey:key,namespace,canonicalName:name,purpose,fragmentRefs:refs,kind});return id;
  }
  for(const r of source){
    const req=byReq.get(r.requirementId);assert.ok(req&&!historical.has(req.id),'Duplicate or unknown test requirement');
    const a=byId.get(req.id).artifact,refs=[...new Set(r.sourceFragments)].sort(),known=new Set(lock.fragments.map(f=>f.id));
    assert.ok(req.sourceFragments.every(f=>refs.includes(f))&&refs.every(f=>known.has(f)));
    assert.ok(r.rationale.trim()&&r.acceptanceRefs.length&&new Set(r.acceptanceRefs).size===r.acceptanceRefs.length);
    assert.ok(r.acceptanceRefs.every(i=>Number.isInteger(i)&&i>0&&i<=a.spec.acceptance.length));
    const key=req.id+'/'+r.slug,id=native('decisao','DEC',r.title,refs,key);
    const governed=a.links.filter(l=>l.relation==='governed-by');
    const spec={profile:'dmn-table/v1',hitPolicy:'UNIQUE',inputs:r.inputs,output:{name:'resultado',type:'string',values:OUTPUTS},
      rules:r.rules.map((row,i)=>({id:native('linha-decisao','DROW',r.title+' '+Object.values(row.when).join(' ')+' '+row.then,refs,key+'/row/'+(i+1)),when:Object.fromEntries(Object.entries(row.when).filter(([,v])=>v!=='*')),then:row.then})),
      cases:r.cases.map((c,i)=>({id:native('caso-teste','CASE',c.name,refs,key+'/case/'+(i+1)),scenario:native('cenario','SCN',c.name,refs,key+'/scenario/'+(i+1)),input:c.input,expected:c.expected}))};
    const exhaustive=analyzeDecision(spec);assert.equal(exhaustive.status,'valid',JSON.stringify(exhaustive.issues));assert.ok(exhaustive.checked>0);
    same(new Set(spec.cases.map(c=>c.expected)),OUTPUTS);
    const hit=new Set(spec.cases.map(c=>{const actual=evaluateDecision(spec,c.input);assert.equal(actual.value,c.expected);return actual.ruleId;}));
    same(hit,spec.rules.map(r=>r.id));
    const decision={apiVersion:'prd.devcomputaria/v1alpha1',kind:'Decision',metadata:{id,title:r.title,status:'draft'},spec,links:[{relation:'satisfies',target:req.id},...governed]};
    const feature=['# language: pt','@requirement_'+req.id+' '+governed.map(x=>'@rule_'+x.target).join(' '),'Funcionalidade: '+r.title,'',...r.cases.flatMap((c,i)=>['  @scenario_'+spec.cases[i].scenario,'  Cenário: '+c.name,'    Dado que os fatos documentados do recorte são '+JSON.stringify(c.input),'    Quando o modelo de triagem é avaliado','    Então o resultado deve ser "'+c.expected+'"',''])].join('\n');
    changes.push({path:'product/decisions/'+id+'.yaml',content:yaml(decision)},{path:'product/behaviors/'+identities.get(id).canonicalName+'.feature',content:feature});
    coverage.push({requirementId:req.id,decisionId:id,acceptanceRefs:r.acceptanceRefs,rationale:r.rationale,sourceFragments:refs,cases:spec.cases.length,inputCombinations:exhaustive.checked,caseIds:spec.cases.map(c=>c.id)});
  }
  assert.equal(coverage.reduce((n,x)=>n+x.cases,0),e.newCases);
  return {changes,identities,coverage,historical};
}
function buildIndex(n,model,lock,contract,identities){
  const idx=contract.indexes.get(n),g=contract.g,rows=[],byId=new Map(model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  const requirements=new Map(lock.requirements.map(r=>[r.id,r])),cand=new Map(lock.candidates.map(r=>[r.id,r])),questions=new Map(lock.ambiguities.map(q=>[q.prdId,q]));
  const refs=new Map(),lookup=new Map();
  function aliases(a){
    const id=a.metadata.id,out=[];
    if(cand.has(id))out.push(cand.get(id).candidateId);
    if(questions.has(id))out.push(questions.get(id).id);
    if(requirements.has(id))out.push(...requirements.get(id).legacyRuleIds,...requirements.get(id).candidateIds);
    if(a.spec.sourceIdentity?.identifier)out.push(a.spec.sourceIdentity.identifier.replace(/^RC\d+\//,''));
    if(a.kind==='BusinessRule'&&a.spec.profile==='sbvr-core/v1')out.push('bcb-rc-'+n+'-'+id.split('-').at(-1).toLowerCase());
    return [...new Set(out)].map(x=>idx.byId.get(x)).filter(Boolean);
  }
  function fragmentsFor(a,visited=new Set()){
    const id=a.metadata.id;if(identities.has(id))return identities.get(id).fragmentRefs;
    if(refs.has(id))return refs.get(id);
    if(visited.has(id))return [];visited=new Set(visited).add(id);
    const source=aliases(a);
    let f=requirements.get(id)?.sourceFragments??(cand.has(id)?[cand.get(id).sourceFragment]:questions.get(id)?.fragmentRefs);
    if(!f)f=source.flatMap(x=>x.fragmentRefs);
    if(!f.length&&['Decision','ReviewRecord'].includes(a.kind)){
      const links=a.kind==='ReviewRecord'?a.spec.targets.map(t=>t.ref):(a.links??[]).filter(l=>l.relation==='satisfies').map(l=>l.target);
      f=links.flatMap(x=>byId.has(x)?fragmentsFor(byId.get(x).artifact,visited):[]);
    }
    f=[...new Set(f)].sort();refs.set(id,f);return f;
  }
  function add(id,kind,purpose,f,path,digest=null,source=[]){
    const fixed=identities.get(id),identityKey=fixed?.identityKey??id,namespace=fixed?.namespace??'prd-as-code';
    purpose=fixed?.purpose??purpose;f=fixed?.fragmentRefs??f;
    const name=canonical(idx.act,f,kind,purpose,namespace,identityKey,g);
    if(fixed)assert.ok(id.endsWith(name),'New artifact does not follow naming convention');
    rows.push({canonicalName:name,originalId:id,identityKey,namespace,kind,purpose,fragmentRefs:f,path,digest,lexflowAliases:source.map(x=>x.canonicalName).sort()});
    lookup.set(id,rows.at(-1));
  }
  for(const x of model.artifacts){
    const a=x.artifact,id=a.metadata.id;assert.ok(productKinds.includes(a.kind),'Unknown kind '+a.kind);
    const f=fragmentsFor(a),source=aliases(a),kind=kinds[a.kind];
    const title=cand.has(id)?a.spec.statement:a.metadata.title;
    add(id,kind,title,f,x.path,x.digest,source);
    if(a.kind==='Decision'){
      for(const row of a.spec.rules)add(row.id,'linha-decisao',a.metadata.title+' '+Object.values(row.when).join(' ')+' '+row.then,f,x.path);
      for(const c of a.spec.cases)add(c.id,'caso-teste',a.metadata.title+' '+Object.values(c.input).join(' ')+' '+c.expected,f,x.path);
    }
  }
  for(const s of model.scenarios){
    const reqIds=s.tags.filter(t=>t.startsWith('@requirement_')).map(t=>t.slice(13));
    const f=[...new Set(reqIds.flatMap(id=>requirements.get(id)?.sourceFragments??[]))].sort();
    add(s.id,'cenario',s.name,f,s.file);
  }
  assert.equal(new Set(rows.map(r=>r.canonicalName)).size,rows.length,'Canonical name collision');
  assert.equal(new Set(rows.map(r=>r.originalId)).size,rows.length,'Native alias identity collision');
  rows.sort((a,b)=>a.canonicalName<b.canonicalName?-1:a.canonicalName>b.canonicalName?1:0);
  return {schemaVersion:'prd-regulatory-name-index/v1',act:idx.act,actKey:idx.actKey,sourcePin,total:rows.length,entries:rows};
}
function safeOutput(out){
  assert.ok(!existsSync(out),'Output directory must not exist');let p=resolve(out);while(!existsSync(p))p=dirname(p);
  const actual=resolve(realpathSync(p),relative(p,resolve(out))),rel=relative(realpathSync(resolve(work,'..')),actual);
  assert.ok(rel==='..'||rel.startsWith('..'+sep)||isAbsolute(rel),'Output cannot be inside examples');
}
function compile(n,base,out,project,contract,lock){
  safeOutput(out);mkdirSync(out,{recursive:true});cpSync(join(base,'product'),join(out,'product'),{recursive:true});cpSync(join(base,'intent.config.yaml'),join(out,'intent.config.yaml'));
  for(const c of project.changes){const p=join(out,c.path);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,c.content,{flag:'wx'});}
  const baseSvc=services(base),before=baseSvc.load(),svc=services(out),v=svc.validate(false);assert.equal(v.valid,true,JSON.stringify(v.model.diagnostics.filter(d=>d.severity==='error')));
  assert.equal(svc.validate(true).valid,false);
  const after=new Map(v.model.artifacts.map(a=>[a.artifact.metadata.id,a]));
  for(const a of before.artifacts)assert.equal(after.get(a.artifact.metadata.id)?.digest,a.digest,'Historical artifact changed');
  const oldRun=baseSvc.testModel(before),run=svc.testModel(v.model),e=expected[n];assert.ok(run.passed);assert.deepEqual(run.unboundScenarios,[]);
  assert.equal(run.tests.length,e.oldCases+e.newCases);assert.equal(v.model.artifacts.length,before.artifacts.length+e.newRequirements);
  const testBy=new Map(run.tests.map(t=>[t.id,t]));for(const t of oldRun.tests)assert.deepEqual(testBy.get(t.id),t,'Historical case changed');
  for(const c of project.coverage)for(const id of c.caseIds){const t=testBy.get(id);assert.ok(t?.passed&&t.decision===c.decisionId);}
  const coverage=new Set(v.model.scenarios.flatMap(s=>s.tags.filter(t=>t.startsWith('@requirement_')).map(t=>t.slice(13))));
  assert.equal(coverage.size,e.historical+e.newRequirements);
  const rows=structural(n,v.model,lock);
  const requirements=rows.map(r=>({...r,modelCoverage:coverage.has(r.id)?'direct-scenario-model':'not-covered-by-direct-scenario',
    operationalEvidence:'not-collected'}));
  const index=buildIndex(n,v.model,lock,contract,project.identities);
  const reviews=v.model.artifacts.filter(a=>a.artifact.kind==='ReviewRecord');
  for(const a of reviews)for(const t of a.artifact.spec.targets)assert.equal(after.get(t.ref)?.digest,t.digest);
  assert.equal(v.model.artifacts.filter(a=>a.artifact.kind==='Evidence').length,0);
  const report={schemaVersion:'regulatory-coverage/v1',resolution:n,scope:'Specification-contract mutation tests and decision-model cases only, not service or compliance tests',sourcePin,
    requirements:e.requirements,structuralChecks:rows.length,negativeMutations:rows.length,priorDirectRequirements:e.historical,newDirectRequirements:e.newRequirements,directRequirements:coverage.size,
    withoutDirectScenario:e.requirements-coverage.size,historicalCases:e.oldCases,newCases:e.newCases,modelCases:run.tests.length,reviewRecords:reviews.length,strict:'blocked',operationalEvidence:'not-collected',nameCount:index.total,requirementsDetail:requirements,newDecisionCoverage:project.coverage};
  return {index,report};
}
const loc=n=>join(work,'rc-'+n+'-2025');
function save(path,content,generate){
  if(generate&&!existsSync(path)){mkdirSync(dirname(path),{recursive:true});writeFileSync(path,content,{flag:'wx'});}
  else assert.equal(readFileSync(path,'utf8'),content,'Stale generated artifact '+path);
}
function evaluate(n,contract,generate=false,output=null){
  const tmp=mkdtempSync(join(tmpdir(),'prd-reg13-'));
  try{
    const base=join(tmp,'reg12');reg12(n,base,n===17);
    const lock=readLock(n),source=fromJson(read('rc'+n+'-cases.json')),m=services(base).load(),project=projectCases(n,contract,m,lock,source);
    const out=output??join(tmp,'reg13'),{index,report}=compile(n,base,out,project,contract,lock);
    const folder=loc(n);
    for(const c of project.changes)save(join(folder,'delta',c.path.slice(8)),c.content,generate);
    const inventory=d=>readdirSync(d,{withFileTypes:true}).flatMap(e=>{assert.ok(e.isFile()||e.isDirectory());return e.isFile()?[e.name]:inventory(join(d,e.name)).map(f=>e.name+'/'+f);});
    same(inventory(join(folder,'delta')),project.changes.map(c=>c.path.slice(8)));
    save(join(folder,'name-index.json'),compact(index),generate);save(join(folder,'coverage-report.json'),json(report),generate);
    const manifest={schemaVersion:'regulatory-coverage-lock/v1',sourcePin,resolution:n,caseSourceSha256:hash(read('rc'+n+'-cases.json')),baseRefinementSha256:hash(readFileSync(join(work,'../regulatory-refinement','rc-'+n+'-2025','overlay-lock.json'))),
      nameIndexSha256:hash(compact(index)),coverageReportSha256:hash(json(report)),delta:Object.fromEntries(project.changes.map(c=>[c.path,hash(c.content)]))};
    save(join(folder,'coverage-lock.json'),json(manifest),generate);
    return Object.fromEntries(Object.entries(report).filter(([k])=>!['requirementsDetail','newDecisionCoverage'].includes(k)));
  }finally{rmSync(tmp,{recursive:true,force:true});}
}
export function check(repo,generate=false){const c=readContract(repo);assert.ok(!generate||repo,'External naming source required');return {resolutions:[16,17].map(n=>evaluate(n,c,generate))};}
export function materialize(n,out){assert.ok(expected[n]);return evaluate(n,readContract(),false,resolve(out));}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,a,b]=process.argv.slice(2);
  if(mode==='--check'&&!b)console.log(json(check(a)));
  else if(mode==='--generate'&&a&&!b)console.log(json(check(a,true)));
  else if(mode==='--materialize'&&a&&b)console.log(json(materialize(Number(a),b)));
  else throw new Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIR');
}
