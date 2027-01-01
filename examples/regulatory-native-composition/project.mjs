import assert from 'node:assert/strict';
import {readFileSync,writeFileSync,mkdirSync,existsSync,mkdtempSync,rmSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import {join,resolve,dirname} from 'node:path';
import {tmpdir} from 'node:os';
import {fileURLToPath,pathToFileURL} from 'node:url';
import {parse,stringify} from 'yaml';
import {hash} from '../regulatory-v2/gates.mjs';
import {materialize as reg14} from '../regulatory-coverage-complete/project.mjs';
import {services} from '../../dist/bootstrap.js';
import {readContract,canonical} from '../regulatory-coverage/project.mjs';
import {sourcePin,verifySource} from '../regulatory-experimental/project.mjs';
import {liftChildFormula,normalizeLocalBranch,analyzeLocalBranch} from '../../dist/domain/sbvr-branch-analysis.js';
import {sortedJson} from '../../dist/domain/model.js';
const work=fileURLToPath(new URL('.',import.meta.url)),prior=resolve(work,'../regulatory-native-v3'),experimental=resolve(work,'../regulatory-expansion');
const pins={merge:'3054ed47bb033a68bfffa98a76582db56db5f661',
  nativeLocks:{16:'341d9c6d24d78f728017055cffcf3b169dd1e9abc11c0cf7393b453beb52abee',17:'caa0386ca6f78d1cb90616847d3f443978cd705a571bfbf460a3b924b66e7d8c'},
  experimentalLocks:{16:'70ba5bcad842a3de4b73a687464e0998351411292e3e6d58d131a6cfa81318f4',17:'88331f38a667d3a6cc385f11ab8192cbb672a83d777d90c56126c3b500840fa7'},
  sourceLinks:{16:'71347158cd5ea4d595a99915ada71ad219cee5ca8e28a1f4265890b528bd4c65',17:'0d6300a46ae48885006e3cf30a101a7790ab9da87c3de9969c94dac892bf0ada'}};
const json=x=>JSON.stringify(x,null,2)+'\n',yaml=x=>stringify(x,{aliasDuplicateObjects:false,lineWidth:0}),load=p=>JSON.parse(readFileSync(p,'utf8'));
const save=(p,b,gen)=>{if(gen&&!existsSync(p)){mkdirSync(dirname(p),{recursive:true});writeFileSync(p,b,{flag:'wx'});}else assert.equal(readFileSync(p,'utf8'),b,'Stale '+p);};
const same=(a,b)=>assert.deepEqual([...a].sort(),[...b].sort());
function validateLinks(n,repo,selection){
  const bytes=readFileSync(join(work,'rc-'+n+'-2025','source-links.json'));assert.equal(hash(bytes),pins.sourceLinks[n]);
  const proof=JSON.parse(bytes);assert.equal(proof.sourceRevision,sourcePin.revision);assert.equal(proof.parent.candidateId,selection.candidateId);
  same(Object.keys(selection.branchSources),proof.branches.map(b=>b.branchId));
  for(const b of proof.branches){
    assert.deepEqual(selection.branchSources[b.branchId],{candidateId:b.candidateId,fragmentId:b.fragmentId});
    assert.equal(b.parent,proof.parent.fragmentId);assert.ok(proof.parent.children.includes(b.fragmentId));assert.ok(b.sourceContextRefs.includes(proof.parent.fragmentId));
  }
  if(repo){
    const raw=execFileSync('git',['-C',repo,'show',proof.sourceRevision+':'+proof.catalogPath],{maxBuffer:16*1024*1024});
    assert.equal(hash(raw),proof.catalogSha256);const cat=parse(raw.toString());
    const clauses=new Map(cat.clauses.map(c=>[c.id,c])),rules=new Map(cat.ruleCandidates.map(c=>[c.id,c]));
    for(const b of [proof.parent,...proof.branches]){
      const c=clauses.get(b.fragmentId),r=rules.get(b.candidateId);
      assert.equal(r.sourceFragment,c.id);assert.ok(c.candidateRuleIds.includes(r.id));
      assert.deepEqual({candidateId:r.id,fragmentId:c.id,sourceLocator:c.sourceLocator,sourceTextSha256:c.sourceTextSha256,parent:c.parent,children:c.children,sourceContextRefs:r.sourceContextRefs,modality:r.modality},
        Object.fromEntries(Object.entries(b).filter(([k])=>k!=='branchId')));
    }
  }
  return proof;
}
function getPrevious(n,dir,pin){
  const folder=join(dir,'rc-'+n+'-2025'),bytes=readFileSync(join(folder,'projection-lock.json'));assert.equal(hash(bytes),pin);
  const lock=JSON.parse(bytes);assert.equal(hash(readFileSync(join(folder,'report.json'))),lock.reportSha256);
  return Object.entries(lock.artifacts).map(([file,digest])=>{const raw=readFileSync(join(folder,file));assert.equal(hash(raw),digest);return {file,digest,raw,artifact:parse(raw.toString())};});
}
function convert(n,e){
  switch(e.op){case 'fact':return {op:e.op,factRef:'FACT-RC'+n+'-'+e.fact,bindings:e.bindings};
    case 'not':return {op:e.op,operand:convert(n,e.operand)};
    case 'all':case 'any':return {op:e.op,operands:e.operands.map(x=>convert(n,x))};
    case 'implies':return {op:e.op,antecedent:convert(n,e.antecedent),consequent:convert(n,e.consequent)};
    case 'forall':case 'exists':return {op:e.op,variable:e.variable,conceptRef:'TERM-RC'+n+'-'+e.concept,body:convert(n,e.body)};
    default:throw Error('Unsupported expression: '+e.op);}
}
function priorBranch(n,b){return {bind:b.bind.map(x=>({variable:x.variable,conceptRef:'TERM-RC'+n+'-'+x.concept})),
  ...(b.when?{when:convert(n,b.when)}:{}),...(b.unless?{unless:convert(n,b.unless)}:{}),assertion:convert(n,b.assertion)};}
export function buildComposition(n,model,ctx,names,repo){
  const sel=load(join(work,'rc'+n+'-selection.json')),proof=validateLinks(n,repo,sel),byId=new Map(model.artifacts.map(x=>[x.artifact.metadata.id,x])),
    old=getPrevious(n,experimental,pins.experimentalLocks[n]).find(x=>x.artifact.spec.sourceCandidate===sel.candidateId);
  const os=old.artifact.spec,target=byId.get(os.target.ref),ts=target.artifact.spec,si=ts.sourceIdentity,idx=names.indexes.get(n),alias=idx.byId.get(sel.candidateId);
  assert.equal(target.digest,os.target.digest);assert.equal(si.identifier,sel.candidateId);assert.equal(si.sourceLocator,proof.parent.sourceLocator);assert.equal(si.sourceTextSha256,proof.parent.sourceTextSha256);assert.equal(ts.modality,proof.parent.modality);assert.equal(alias.canonicalName,os.canonicalCandidate);
  assert.deepEqual(ts.review.limitations,os.originalLimitations);assert.deepEqual(ts.review.questionRefs,os.questionRefs);
  const limits=new Set([...ts.review.limitations,...os.model.limitations]),questions=new Set(ts.review.questionRefs),changes=[],analyses=[],omittedFragments=proof.parent.children.filter(f=>!proof.branches.some(b=>b.fragmentId===f));
  same(os.model.branches.map(b=>b.id),proof.branches.map(b=>b.branchId));
  const branches=proof.branches.map(b=>{
    const child=byId.get('BR-'+b.candidateId),cs=child.artifact.spec,csi=cs.sourceIdentity;
    assert.equal(csi.identifier,b.candidateId);assert.equal(csi.sourceLocator,b.sourceLocator);assert.equal(csi.sourceTextSha256,b.sourceTextSha256);assert.equal(cs.modality,b.modality);
    if(ctx.source){const lex=ctx.source.get(b.candidateId);assert.equal(lex.sourceFragment,b.fragmentId);assert.equal(lex.modality,b.modality);assert.deepEqual(lex.limitations,cs.review.limitations);}
    const lifted=liftChildFormula(cs.formulation);assert.ok(lifted,'Child formula not structurally liftable');
    const previous=priorBranch(n,os.model.branches.find(x=>x.id===b.branchId)),equal=sortedJson(normalizeLocalBranch(lifted))===sortedJson(normalizeLocalBranch(previous));
    if(!equal){
      assert.equal(n,17);assert.equal(b.branchId,'B-COMUNICA');
      assert.deepEqual(normalizeLocalBranch({...lifted,when:previous.when}),normalizeLocalBranch(previous));
      const expected={op:'all',operands:[previous.when,{op:'fact',factRef:'FACT-RC17-F-EFETIVA-NOME',bindings:{instituicao:'i',alteracao:'a'}}]};
      assert.deepEqual(normalizeLocalBranch({...lifted,when:expected}),normalizeLocalBranch(lifted));
      changes.push({branch:b.branchId,change:'child guard F-EFETIVA-NOME restored',previousGuard:previous.when,childGuard:lifted.when,historicalCaseParity:'not-claimed'});
    }
    const a={id:b.branchId,sourceFragmentRef:b.fragmentId,
      sourceAnchor:{ref:child.artifact.metadata.id,digest:child.digest,sourceRevision:csi.revision,sourceLocator:csi.sourceLocator,sourceTextSha256:csi.sourceTextSha256,
        parentFragmentRef:proof.parent.fragmentId,relation:'direct-structural-child',catalogRevision:proof.sourceRevision,catalogSha256:proof.catalogSha256},
      modality:cs.modality,...lifted};
    cs.review.limitations.forEach(l=>limits.add(l));cs.review.questionRefs.forEach(q=>questions.add(q));
    analyses.push({branch:b.branchId,...analyzeLocalBranch(a)});
    return a;
  });
  assert.equal(changes.length,n===16?0:1);
  limits.add('NATIVE-02: structural child projection and bounded propositional abstraction only; no factual or deontic execution, no legal approval.');
  limits.add('Other direct source fragments are not automatically added as branches: '+omittedFragments.join(', ')+'. Review and modality remain separate.');
  const name=canonical(idx.act,alias.fragmentRefs,'regra',os.model.title,'prd-reg20-native-composition',sel.candidateId,names.g);
  return {file:'formalizations/'+name+'.yaml',artifact:{apiVersion:'prd.devcomputaria/v1alpha1',kind:'RuleFormalization',metadata:{id:'RFORM-'+name,title:os.model.title,status:'draft'},
    spec:{profile:'sbvr-typed/v3',target:os.target,sourceIdentity:{candidateId:si.identifier,sourceRevision:si.revision,sourceLocator:si.sourceLocator,sourceTextSha256:si.sourceTextSha256,canonicalCandidate:alias.canonicalName},
      branches,review:{status:'pending'},claim:'candidate-factual-observation-only',strictGate:'blocked',limitations:[...limits],questionRefs:[...questions].sort()}},
    experimental:{file:old.file,digest:old.digest,previousCases:os.cases.length,nativeExecution:'not-implemented'},omittedFragments,changes,analyses,rationale:sel.rationale};
}
function addPrevious(n,out){
  reg14(n,out);
  for(const a of getPrevious(n,prior,pins.nativeLocks[n])){
    const p=join(out,'product',a.file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,a.raw,{flag:'wx'});
  }
}
export function check(repo,gen=false){
  assert.ok(!gen||repo,'External pinned source required');
  const names=readContract(),tmp=mkdtempSync(join(tmpdir(),'reg20-'));
  try{return {sourceVerification:repo?'external-pinned-catalog':'offline-pinned-projection',resolutions:[16,17].map(n=>{
    const base=join(tmp,'base-'+n),folder=join(work,'rc-'+n+'-2025');addPrevious(n,base);const svc=services(base),v=svc.validate(false);assert.equal(v.valid,true);assert.equal(svc.validate(true).valid,false);
    const ctx=verifySource(n,repo),o=buildComposition(n,v.model,ctx,names,repo),bytes=yaml(o.artifact),path='product/'+o.file;
    const m=svc.compile([...svc.workspace.productFiles(),{path,text:bytes}]);assert.ok(!m.diagnostics.some(d=>d.severity==='error'),JSON.stringify(m.diagnostics.filter(d=>d.severity==='error')));
    assert.equal(m.artifacts.length,v.model.artifacts.length+1);
    for(const a of v.model.artifacts)assert.equal(m.artifacts.find(x=>x.artifact.metadata.id===a.artifact.metadata.id).digest,a.digest,'Preserved digest changed');
    assert.deepEqual(svc.testModel(m),svc.testModel(v.model));
    const rr=m.artifacts.filter(x=>x.artifact.kind==='ReviewRecord');for(const r of rr)for(const t of r.artifact.spec.targets)assert.equal(m.artifacts.find(x=>x.artifact.metadata.id===t.ref).digest,t.digest);
    assert.equal(m.diagnostics.filter(d=>d.code==='RFORM_PENDING').length,3);
    assert.equal(m.edges.filter(e=>e.from===o.artifact.metadata.id&&e.relation==='formalization-branch-source').length,o.artifact.spec.branches.length);
    save(join(folder,o.file),bytes,gen);
    const report={schemaVersion:'regulatory-native-02-report/v1',sourcePin,pins,resolution:n,stage:'NATIVE-02',nativeEvaluation:'not-implemented',reviewStatus:'pending',strictGate:'blocked',
      priorArtifacts:v.model.artifacts.length,priorRform:2,added:1,reviewRecords:rr.length,modelCases:svc.testModel(m).tests.length,composition:{id:o.artifact.metadata.id,file:o.file,target:o.artifact.spec.target,experimental:o.experimental,
      branches:o.artifact.spec.branches.map(b=>({id:b.id,sourceAnchor:b.sourceAnchor,modality:b.modality})),omittedFragments:o.omittedFragments,changes:o.changes,analyses:o.analyses,rationale:o.rationale}};
    save(join(folder,'report.json'),json(report),gen);
    const lock={schemaVersion:'regulatory-native-02-lock/v1',sourcePin,pins,resolution:n,selectionSha256:hash(readFileSync(join(work,'rc'+n+'-selection.json'))),reportSha256:hash(json(report)),artifacts:{[o.file]:hash(bytes)}};
    save(join(folder,'projection-lock.json'),json(lock),gen);
    return {resolution:n,priorArtifacts:report.priorArtifacts,added:1,branches:o.artifact.spec.branches.length,correctedGuards:o.changes.length,reviewRecords:rr.length,modelCases:report.modelCases,strictGate:'blocked'};
  })};}finally{rmSync(tmp,{recursive:true,force:true});}
}
export function materialize(n,out){
  assert.ok([16,17].includes(n)&&!existsSync(out));check();addPrevious(n,out);
  const folder=join(work,'rc-'+n+'-2025'),lock=load(join(folder,'projection-lock.json'));
  for(const [file,digest] of Object.entries(lock.artifacts)){const b=readFileSync(join(folder,file));assert.equal(hash(b),digest);const p=join(out,'product',file);mkdirSync(dirname(p),{recursive:true});writeFileSync(p,b,{flag:'wx'});}
  const svc=services(out);assert.equal(svc.validate(false).valid,true);assert.equal(svc.validate(true).valid,false);return {resolution:n,formalizations:3,strictGate:'blocked'};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [mode,arg,out]=process.argv.slice(2);
  if(mode==='--check')console.log(json(check(arg)));else if(mode==='--generate'&&arg)console.log(json(check(arg,true)));
  else if(mode==='--materialize'&&arg&&out)console.log(json(materialize(Number(arg),resolve(out))));
  else throw Error('Usage: --check [LEXFLOW] | --generate LEXFLOW | --materialize 16|17 NEW_DIRECTORY');
}
