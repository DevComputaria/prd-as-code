import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parse } from 'yaml';

const base = fileURLToPath(new URL('.', import.meta.url));
const hexCommit = /^[a-f0-9]{40}$/;
const git = (repo, ...args) => execFileSync('git', ['-C', repo, ...args], {
  env: { ...process.env, GIT_NO_LAZY_FETCH: '1' }, maxBuffer: 16 * 1024 * 1024,
});
const show = (repo, rev, path) => {
  assert.match(rev, hexCommit);
  assert.match(path, /^[A-Za-z0-9_./-]+$/);
  assert.ok(!path.split('/').some(p => p === '' || p === '..' || p === '.'));
  return git(repo, 'show', rev + ':' + path);
};
const normalize = value => value.normalize('NFD').replace(/\p{M}/gu, '')
  .replace(/[º°\u200b\u200c\u200d\ufeff]/gu, '').replace(/\s+/g, ' ').trim().toLowerCase();
function verifyCatalog(number, navigator, lexflow) {
  const catalog = JSON.parse(readFileSync(resolve(base, `rc-${number}-2025/regulatory-catalog.json`), 'utf8'));
  const n = catalog.navigator, l = catalog.lexflow;
  const raw = show(navigator, n.revision, n.path);
  const blob = createHash('sha1').update(`blob ${raw.length}\0`).update(raw).digest('hex');
  assert.equal(blob, n.gitBlobSha1, 'Navigator blob changed');
  const norm = JSON.parse(raw);
  assert.equal(`${norm.ano}/${norm.id}`, n.documentKey);
  assert.equal(norm.link, catalog.act.officialUrl);
  assert.equal(normalize(norm.conteudo.tipo), normalize(catalog.act.type));
  assert.equal(norm.conteudo.numero, number);
  assert.equal(norm.conteudo.data.slice(0, 10), catalog.act.date);
  const structuredBytes = show(lexflow, l.revision, l.structuredPath);
  const doc = JSON.parse(structuredBytes);
  assert.equal(normalize(doc.norma.tipo), normalize(catalog.act.type));
  assert.equal(doc.norma.numero, number);
  assert.equal(doc.norma.data, catalog.act.date);
  const dir = `bcb-rc-${number}-28-11-2025/sbvr/`;
  const actualPaths = git(lexflow, 'ls-tree', '-r', '--name-only', l.revision, '--', dir).toString()
    .trim().split('\n').filter(p => p.endsWith('.yaml')).sort();
  assert.deepEqual(catalog.rules.map(r => r.sourcePath).sort(), actualPaths);
  assert.equal(new Set(catalog.rules.map(r => r.ruleId)).size, catalog.rules.length);
  for (const rule of catalog.rules) {
    const bytes = show(lexflow, l.revision, rule.sourcePath);
    assert.equal(createHash('sha256').update(bytes).digest('hex'), rule.sha256, rule.ruleId);
    const r = parse(bytes.toString('utf8'));
    assert.equal(r.id, rule.ruleId);
    assert.equal(r.referencia_normativa.numero, number);
    assert.equal(String(r.referencia_normativa.data), catalog.act.date);
    assert.equal(r.artigo, rule.article);
    assert.equal(r.modalidade, rule.modality);
    assert.deepEqual((r.ambiguidades_relacionadas ?? []).map(a => a.id), rule.ambiguityIds);
    // Preserve each source statement verbatim (apart from the two prior scoped
    // pilots, which are documented projections, not textual imports).
    const isPilot = rule.ruleId === (number === 16 ? 'bcb-rc-16-r16' : 'bcb-rc-17-r03');
    const brId = `BR-RC${number}-${rule.ruleId.split('-').at(-1).toUpperCase()}`;
    assert.equal(rule.prdIds[0], brId);
    const br = parse(readFileSync(resolve(base, `rc-${number}-2025/product/rules/${brId}.yaml`), 'utf8'));
    assert.equal(br.metadata.id, brId);
    if (!isPilot) assert.equal(normalize(br.spec.statement), normalize(r.regra_sbvr), brId + ': source statement differs');

  }
  // Compare article identities in the pinned source text, LexFlow structure and catalog.
  // This checks top-level articles and lexical caput correspondence, not legal equivalence
  // or exhaustive inciso/parágrafo coverage.
  const articles = doc.estrutura.capitulos.flatMap(c => c.artigos);
  const coverage = JSON.parse(readFileSync(resolve(base, `rc-${number}-2025/structural-coverage.json`), 'utf8'));
  assert.equal(coverage.structuredSource.revision, l.revision);
  assert.equal(coverage.structuredSource.path, l.structuredPath);
  assert.equal(coverage.structuredSource.sha256, createHash('sha256').update(structuredBytes).digest('hex'));
  const exactUnits = new Map();
  function addUnit(id, text) {
    assert.equal(typeof text, 'string', 'Invalid text in structured source');
    assert.ok(!exactUnits.has(id), 'Duplicate structured fragment ' + id);
    exactUnits.set(id, createHash('sha256').update(text,'utf8').digest('hex'));
  }
  function children(node, prefix) {
    for (const [collection, label] of [['paragrafos','par'],['incisos','inc'],['alineas','al'],['itens','item']]) {
      for (const child of node[collection] ?? []) {
        const id = `${prefix}-${label}-${child.id}`;
        addUnit(id, child.texto);
        children(child,id);
      }
    }
  }
  for (const a of articles) {
    const prefix=`art-${a.id}`;
    addUnit(prefix+'-caput',a.caput);
    children(a,prefix);
  }
  assert.equal(coverage.articleCount,articles.length);
  assert.equal(coverage.fragmentCount,exactUnits.size);
  assert.equal(coverage.fragments.length,exactUnits.size);
  assert.equal(new Set(coverage.fragments.map(f=>f.fragment)).size,exactUnits.size);
  for (const f of coverage.fragments) assert.equal(f.sha256,exactUnits.get(f.fragment),f.fragment+': structured unit digest differs');

  const headers = [...norm.conteudo.texto.matchAll(/^\s*Art\.\s*(\d+)\s*(?:[ºo.]|(?=\s))/gm)];
  const navigatorArticles = headers.map(h => Number(h[1]));
  const lexflowArticles = articles.map(a => Number(a.id));
  const catalogArticles = [...new Set(catalog.rules.map(r => {
    const m = r.article.match(/Art\.\s*(\d+)/i);
    assert.ok(m, `Unrecognized article locator: ${r.article}`);
    return Number(m[1]);
  }))].sort((a, b) => a - b);
  assert.deepEqual(navigatorArticles, lexflowArticles, 'Navigator/LexFlow article inventory differs');
  assert.deepEqual(catalogArticles, lexflowArticles, 'Catalog article coverage differs');
  const caputMismatches = articles.filter((a, i) => {
    const body = norm.conteudo.texto.slice(headers[i].index, headers[i + 1]?.index);
    return !a.caput || !normalize(body).includes(normalize(a.caput));
  }).map(a => a.id);
  // These are reviewed source-format discrepancies at pinned revisions, not passing
  // lexical matches. Any new discrepancy must stop verification for investigation.
  assert.deepEqual(caputMismatches, number === 16 ? [25] : [13], 'Unexpected caput comparison result');
  const article = articles.find(a => a.id === (number === 16 ? 4 : 3));
  const fragment = number === 16 ? article.paragrafos.find(p => String(p.id) === '2').texto : article.caput;
  assert.ok(normalize(norm.conteudo.texto).includes(normalize(fragment)), 'Pilot fragment does not match Navigator snapshot');
  console.log(`RC ${number}: ${catalog.rules.length} rule references verified, ${lexflowArticles.length} article IDs and ${exactUnits.size} structured unit hashes verified; ${lexflowArticles.length - caputMismatches.length}/${lexflowArticles.length} caputs matched lexically. Source-format discrepancy at art. ${caputMismatches.join(', ')} (see README). Pilot fragment matched.`);
}
const args = process.argv.slice(2);
if (args.length !== 2) {
  console.error('Usage: node examples/regulatory/verify-sources.mjs <navigator checkout> <lexflow checkout>');
  process.exitCode = 2;
} else {
  try {
    verifyCatalog(16, resolve(args[0]), resolve(args[1]));
    verifyCatalog(17, resolve(args[0]), resolve(args[1]));
  } catch (error) {
    console.error('Source verification failed:', error.message);
    process.exitCode = 1;
  }
}
