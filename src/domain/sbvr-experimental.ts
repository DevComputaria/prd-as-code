/** Experimental finite open-world evaluator. Fact truth is not a compliance result. */
export type Truth = 'T' | 'F' | 'U';
export type Signature = Record<string,string>;
export type Binding = Record<string,string>;
export type Expr =
  | {op:'fact';fact:string;bindings:Binding}
  | {op:'not';operand:Expr}
  | {op:'all'|'any';operands:Expr[]}
  | {op:'implies';antecedent:Expr;consequent:Expr}
  | {op:'forall'|'exists';variable:string;concept:string;body:Expr}
  | {op:'elapsedDays';start:{event:string;bindings:Binding};end:{event:string;bindings:Binding};maxDays:number;policy:'synthetic-calendar-days-v1'};
export interface Branch {id:string;bind:{variable:string;concept:string}[];when?:Expr;unless?:Expr;assertion:Expr}
export interface Model {types:string[];predicates:Record<string,Signature>;eventTypes:Record<string,Signature>;branches:Branch[];exclusiveFacts?:string[][]}
export interface Domain {members:string[];complete:boolean}
export interface Snapshot {domains:Record<string,Domain>;facts:{fact:string;bindings:Binding;value:Truth}[];events:{event:string;bindings:Binding;date:string}[]}
export type Scope = 'applicable'|'outside-slice'|'exception-documented'|'unknown';
export interface BranchObservation {branchId:string;bindings:Binding;scope:Scope;assertion:Truth}
export interface Evaluation {observations:BranchObservation[];incompleteBranches:string[];claim:'synthetic-factual-observation-only';strictGate:'blocked'}
const maxSteps=100000;
const maxExprNodes=10000;
const safeName=/^[A-Za-z][A-Za-z0-9_-]*$/;
const safeId=/^[A-Za-z0-9][A-Za-z0-9_.:-]*$/;
const truthSet=new Set(['T','F','U']);
function require(ok:unknown,msg:string):asserts ok {if(!ok)throw new Error('SBVR_EXPERIMENTAL: '+msg);}
function record(x:unknown):x is Record<string,unknown>{return !!x&&typeof x==='object'&&!Array.isArray(x);}
function exact(x:unknown,names:string[],optional:string[]=[]):asserts x is Record<string,unknown>{
  require(record(x),'expected record');require(names.every(k=>Object.hasOwn(x,k))&&Object.keys(x).every(k=>names.includes(k)||optional.includes(k)),'unexpected or missing field');
}
function uniqueStrings(x:unknown):asserts x is string[]{
  require(Array.isArray(x)&&x.every(v=>typeof v==='string'&&safeId.test(v))&&new Set(x).size===x.length,'invalid or duplicate identifiers');
}
export const not=(v:Truth):Truth=>v==='T'?'F':v==='F'?'T':'U';
export function all(values:Truth[]):Truth{return values.includes('F')?'F':values.includes('U')?'U':'T';}
export function any(values:Truth[]):Truth{return values.includes('T')?'T':values.includes('U')?'U':'F';}
export const implies=(a:Truth,b:Truth):Truth=>any([not(a),b]);
export function quantified(op:'forall'|'exists',values:Truth[],complete:boolean):Truth {
  const result=op==='forall'?all(values):any(values);
  // Over incomplete domains only an observed counterexample/witness decides.
  if(!complete&&((op==='forall'&&result==='T')||(op==='exists'&&result==='F')))return 'U';
  return result;
}
function dateDay(s:string):number {
  require(typeof s==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(s),'event date must be YYYY-MM-DD');
  const t=Date.parse(s+'T00:00:00.000Z');
  require(Number.isFinite(t)&&new Date(t).toISOString().slice(0,10)===s,'invalid event date');
  return t/86400000;
}
function signatureCheck(sig:unknown,types:Set<string>):asserts sig is Signature{
  require(record(sig)&&Object.keys(sig).length>0,'empty predicate signature');
  for(const [role,type] of Object.entries(sig))require(safeName.test(role)&&typeof type==='string'&&types.has(type),'unknown role or concept');
}
function bindingsCheck(sig:Signature,b:unknown,scope:Map<string,string>):asserts b is Binding{
  require(record(b)&&Object.keys(b).length===Object.keys(sig).length,'role binding cardinality');
  for(const [role,concept] of Object.entries(sig)){const variable=b[role];require(typeof variable==='string'&&scope.get(variable)===concept,'free or ill-typed variable: '+role);}
}
function enter(variable:string,concept:string,scope:Map<string,string>,types:Set<string>):Map<string,string>{
  require(safeName.test(variable)&&types.has(concept)&&!scope.has(variable),'invalid/duplicate lexical binder');
  const next=new Map(scope);next.set(variable,concept);return next;
}
export function validateModel(model:Model){
  exact(model,['types','predicates','eventTypes','branches'],['candidateId','title','limitations','exclusiveFacts']);
  uniqueStrings(model.types);require(model.types.length>0,'no concepts');const types=new Set(model.types);
  require(record(model.predicates)&&record(model.eventTypes),'missing signatures');
  for(const signatures of [model.predicates,model.eventTypes])for(const [id,sig] of Object.entries(signatures)){require(safeId.test(id),'invalid signature id');signatureCheck(sig,types);}
  if(model.exclusiveFacts!==undefined){
    require(Array.isArray(model.exclusiveFacts),'invalid exclusivity list');
    for(const group of model.exclusiveFacts){
      uniqueStrings(group);require(group.length>=2,'exclusivity group needs at least two predicates');
      require(group.every(f=>Object.hasOwn(model.predicates,f)),'unknown exclusive predicate');
      const signature=(f:string)=>JSON.stringify(Object.entries(model.predicates[f]!).sort(([a],[b])=>a<b?-1:a>b?1:0));
      require(group.every(f=>signature(f)===signature(group[0]!)),'exclusive predicates must have equal typed roles');
    }
  }
  let totalNodes=0;
  function expr(e:Expr,scope:Map<string,string>,depth=0):void{
    require(depth<=64&&++totalNodes<=maxExprNodes,'expression budget exceeded');
    require(record(e)&&typeof e.op==='string','invalid expression');
    switch(e.op){
      case 'fact': {
        exact(e,['op','fact','bindings']);require(Object.hasOwn(model.predicates,e.fact),'unknown fact');bindingsCheck(model.predicates[e.fact]!,e.bindings,scope);break;
      }
      case 'not':exact(e,['op','operand']);expr(e.operand,scope,depth+1);break;
      case 'all':case 'any':exact(e,['op','operands']);require(Array.isArray(e.operands)&&e.operands.length>=2,'connective needs two operands');e.operands.forEach(x=>expr(x,scope,depth+1));break;
      case 'implies':exact(e,['op','antecedent','consequent']);expr(e.antecedent,scope,depth+1);expr(e.consequent,scope,depth+1);break;
      case 'forall':case 'exists':exact(e,['op','variable','concept','body']);expr(e.body,enter(e.variable,e.concept,scope,types),depth+1);break;
      case 'elapsedDays':{
        exact(e,['op','start','end','maxDays','policy']);
        require(e.policy==='synthetic-calendar-days-v1'&&Number.isInteger(e.maxDays)&&e.maxDays>=0&&e.maxDays<=36500,'unapproved experimental date policy or limit');
        for(const ev of [e.start,e.end]){exact(ev,['event','bindings']);require(Object.hasOwn(model.eventTypes,ev.event),'unknown event');bindingsCheck(model.eventTypes[ev.event]!,ev.bindings,scope);}break;
      }
      default:throw new Error('SBVR_EXPERIMENTAL: unsupported expression');
    }
  }
  require(Array.isArray(model.branches)&&model.branches.length>0,'no branches');
  const ids=new Set<string>();
  for(const b of model.branches){
    exact(b,['id','bind','assertion'],['when','unless']);require(typeof b.id==='string'&&safeId.test(b.id)&&!ids.has(b.id),'duplicate/invalid branch ID');ids.add(b.id);
    require(Array.isArray(b.bind),'invalid binders');
    let scope=new Map<string,string>();for(const q of b.bind){exact(q,['variable','concept']);scope=enter(q.variable,q.concept,scope,types);}
    for(const x of [b.when,b.unless,b.assertion])if(x!==undefined)expr(x,scope);
  }
}
function key(id:string,sig:Signature,bindings:Binding){return JSON.stringify([id,...Object.keys(sig).sort().map(r=>[r,bindings[r]])]);}
function grounded(b:Binding,env:Binding):Binding{return Object.fromEntries(Object.entries(b).map(([r,v])=>[r,env[v]!]));}
export function evaluateOpenWorld(model:Model,snapshot:Snapshot):Evaluation{
  validateModel(model);exact(snapshot,['domains','facts','events'],['id','expected','expectedIncompleteBranches']);
  require(record(snapshot.domains)&&Object.keys(snapshot.domains).length===model.types.length,'domain inventory differs from types');
  const domains=new Map<string,Set<string>>();let steps=0;
  function tick(){require(++steps<=maxSteps,'evaluation budget exceeded');}
  for(const t of model.types){const d=snapshot.domains[t];exact(d,['members','complete']);uniqueStrings(d.members);require(typeof d.complete==='boolean','domain completeness must be explicit');domains.set(t,new Set(d.members));}
  function validateGround(sig:Signature,bindings:Binding){
    require(record(bindings)&&Object.keys(bindings).length===Object.keys(sig).length,'ground role cardinality');
    for(const [role,t] of Object.entries(sig))require(typeof bindings[role]==='string'&&domains.get(t)?.has(bindings[role]!), 'entity not in declared typed domain');
  }
  const facts=new Map<string,Truth>(),events=new Map<string,number>();
  require(Array.isArray(snapshot.facts)&&Array.isArray(snapshot.events),'invalid evidence inventory');
  for(const f of snapshot.facts){
    tick();exact(f,['fact','bindings','value']);require(Object.hasOwn(model.predicates,f.fact)&&truthSet.has(f.value),'unknown fact/value');
    const sig=model.predicates[f.fact]!;validateGround(sig,f.bindings);const k=key(f.fact,sig,f.bindings);
    require(!facts.has(k),'duplicate or contradictory factual observations');facts.set(k,f.value);
  }
  for(const group of model.exclusiveFacts??[]){
    const seen=new Set<string>(),members=new Set(group);
    for(const f of snapshot.facts){tick();if(f.value!=='T'||!members.has(f.fact))continue;
      const k=key('exclusive',model.predicates[f.fact]!,f.bindings);
      require(!seen.has(k),'mutually exclusive facts both observed true');seen.add(k);
    }
  }
  for(const ev of snapshot.events){
    tick();exact(ev,['event','bindings','date']);require(Object.hasOwn(model.eventTypes,ev.event),'unknown event');
    const sig=model.eventTypes[ev.event]!;validateGround(sig,ev.bindings);const k=key(ev.event,sig,ev.bindings);
    require(!events.has(k),'duplicate or contradictory event observation');events.set(k,dateDay(ev.date));
  }
  function expr(e:Expr,env:Binding):Truth{
    tick();
    switch(e.op){
      case 'fact':return facts.get(key(e.fact,model.predicates[e.fact]!,grounded(e.bindings,env)))??'U';
      case 'not':return not(expr(e.operand,env));
      case 'all':return all(e.operands.map(x=>expr(x,env)));
      case 'any':return any(e.operands.map(x=>expr(x,env)));
      case 'implies':return implies(expr(e.antecedent,env),expr(e.consequent,env));
      case 'forall':case 'exists': {
        const d=snapshot.domains[e.concept]!;
        return quantified(e.op,d.members.map(member=>expr(e.body,{...env,[e.variable]:member})),d.complete);
      }
      case 'elapsedDays':{
        const get=(ev:{event:string;bindings:Binding})=>events.get(key(ev.event,model.eventTypes[ev.event]!,grounded(ev.bindings,env)));
        const start=get(e.start),end=get(e.end);if(start===undefined||end===undefined||end<start)return 'U';
        return end-start<=e.maxDays?'T':'F';
      }
    }
  }
  const observations:BranchObservation[]=[],incompleteBranches:string[]=[];
  for(const b of model.branches){
    if(b.bind.some(q=>!snapshot.domains[q.concept]!.complete))incompleteBranches.push(b.id);
    // Branch binders are local. No joint Cartesian product between independent branches.
    function visit(i:number,env:Binding):void{
      tick();if(i<b.bind.length){const q=b.bind[i]!;for(const member of snapshot.domains[q.concept]!.members)visit(i+1,{...env,[q.variable]:member});return;}
      const guard=b.when?expr(b.when,env):'T';
      let scope:Scope,assertion:Truth='U';
      if(guard==='F')scope='outside-slice';
      else if(guard==='U')scope='unknown';
      else {const exception=b.unless?expr(b.unless,env):'F';scope=exception==='T'?'exception-documented':exception==='U'?'unknown':'applicable';if(scope==='applicable')assertion=expr(b.assertion,env);}
      observations.push({branchId:b.id,bindings:env,scope,assertion});
    }
    visit(0,{});
  }
  return {observations,incompleteBranches,claim:'synthetic-factual-observation-only',strictGate:'blocked'};
}
