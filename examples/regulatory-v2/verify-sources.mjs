import assert from 'node:assert/strict';
import { mkdtempSync, readFileSync, readdirSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { pathToFileURL } from 'node:url';
import { project,base } from './project.mjs';
function compare(a,b){
  const files=readdirSync(a,{withFileTypes:true}).sort((x,y)=>x.name.localeCompare(y.name));
  assert.deepEqual(files.map(e=>e.name),readdirSync(b).sort((x,y)=>x.localeCompare(y)));
  for(const file of files){
    if(file.isDirectory())compare(join(a,file.name),join(b,file.name));
    else assert.deepEqual(readFileSync(join(a,file.name)),readFileSync(join(b,file.name)),join(b,file.name)+' differs from pinned projection');
  }
}
export function verifySources(lexflow,navigator,p=base){
  assert.ok(lexflow&&navigator,'Both pinned source repositories are required');
  const temp=mkdtempSync(join(tmpdir(),'prd-regulatory-v2-'));
  try{
    const reports=[];
    for(const n of [16,17]){
      const counts=project(n,lexflow,navigator,temp);
      compare(join(temp,'rc-'+n+'-2025'),join(p,'rc-'+n+'-2025'));
      reports.push({resolution:n,counts,status:'verified-by-regeneration'});
    }
    return reports;
  }finally{rmSync(temp,{recursive:true,force:true});}
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href){
  const [lexflow,navigator]=process.argv.slice(2);
  assert.ok(lexflow&&navigator,'Usage: node verify-sources.mjs LEXFLOW NAVIGATOR');
  for(const r of verifySources(lexflow,navigator))console.log('RC',r.resolution,'pinned source and exact projection verified',r.counts);
}
