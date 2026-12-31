import assert from 'node:assert/strict';
import { mkdtempSync, readFileSync, readdirSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { project,base } from './project.mjs';
const [lexflow,navigator]=process.argv.slice(2);
assert.ok(lexflow&&navigator,'Usage: node verify-sources.mjs LEXFLOW NAVIGATOR');
const temp=mkdtempSync(join(tmpdir(),'prd-regulatory-v2-'));
function compare(a,b){
  const files=readdirSync(a,{withFileTypes:true}).sort((x,y)=>x.name.localeCompare(y.name));
  assert.deepEqual(files.map(e=>e.name),readdirSync(b).sort((x,y)=>x.localeCompare(y)));
  for(const file of files){
    if(file.isDirectory())compare(join(a,file.name),join(b,file.name));
    else assert.deepEqual(readFileSync(join(a,file.name)),readFileSync(join(b,file.name)),join(b,file.name)+' differs from pinned projection');
  }
}
try{
  for(const n of [16,17]){
    const counts=project(n,lexflow,navigator,temp);
    compare(join(temp,'rc-'+n+'-2025'),join(base,'rc-'+n+'-2025'));
    console.log('RC',n,'pinned source and exact projection verified',counts);
  }
}finally{rmSync(temp,{recursive:true,force:true});}
