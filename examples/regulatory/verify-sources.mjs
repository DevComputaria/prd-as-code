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
  const doc = JSON.parse(show(lexflow, l.revision, l.structuredPath));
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
  }
  // Confirm only the selected text fragment, not all the normative interpretations.
  const article = doc.estrutura.capitulos.flatMap(c => c.artigos).find(a => a.id === (number === 16 ? 4 : 3));
  const fragment = number === 16 ? article.paragrafos.find(p => String(p.id) === '2').texto : article.caput;
  assert.ok(normalize(norm.conteudo.texto).includes(normalize(fragment)), 'Pilot fragment does not match Navigator snapshot');
  console.log(`RC ${number}: ${catalog.rules.length} source references verified, pilot fragment matched (text only).`);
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
