import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { spawnSync } from 'node:child_process';
import { services } from '../dist/bootstrap.js';

const cli = resolve('dist/interfaces/cli/main.js');
const root = number => resolve(`examples/regulatory/rc-${number}-2025`);
const catalog = number => JSON.parse(readFileSync(resolve(root(number), 'regulatory-catalog.json'), 'utf8'));
const run = (number, ...args) => spawnSync(process.execPath, [cli, '-C', root(number), ...args], { encoding: 'utf8' });
for (const [number, count, pilot, key, fragment, scenarios] of [
  [16, 81, 'r16', '2025/normativos_52766', 'art-4-par-2', 3],
  [17, 36, 'r03', '2025/normativos_52767', 'art-3-caput', 4],
]) {
  test(`RC ${number} catalog is pinned and only the pilot is modeled`, () => {
    const c = catalog(number), s = services(root(number)), m = s.load();
    assert.equal(c.act.number, number);
    assert.equal(c.act.date, '2025-11-28');
    assert.equal(c.navigator.documentKey, key);
    assert.match(c.navigator.revision, /^[a-f0-9]{40}$/);
    assert.match(c.navigator.gitBlobSha1, /^[a-f0-9]{40}$/);
    assert.match(c.lexflow.revision, /^[a-f0-9]{40}$/);
    assert.equal(c.rules.length, count);
    assert.equal(new Set(c.rules.map(r => r.ruleId)).size, count);
    for (const r of c.rules) {
      assert.ok(r.ruleId.startsWith(`bcb-rc-${number}-`));
      assert.equal(r.sourcePath, `bcb-rc-${number}-28-11-2025/sbvr/${r.ruleId}.yaml`);
      assert.match(r.sha256, /^[a-f0-9]{64}$/);
      assert.ok(r.article);
      if (r.ruleId !== `bcb-rc-${number}-${pilot}`) {
        assert.equal(r.status, 'not-modeled');
        assert.deepEqual(r.prdIds, []);
      }
    }
    const modeled = c.rules.filter(r => r.status === 'draft-example');
    assert.equal(modeled.length, 1);
    assert.equal(modeled[0].ruleId, `bcb-rc-${number}-${pilot}`);
    assert.equal(modeled[0].prdIds.length, 3);
    const byId = new Map(m.artifacts.map(a => [a.artifact.metadata.id, a.artifact]));
    assert.ok(m.artifacts.every(a => a.artifact.metadata.status === 'draft'));
    assert.ok(m.artifacts.every(a => a.artifact.kind !== 'Evidence'));
    assert.deepEqual(modeled[0].prdIds.map(id => byId.get(id)?.kind), ['BusinessRule', 'Requirement', 'Decision']);
    const req = byId.get(modeled[0].prdIds[1]);
    assert.deepEqual(req.spec.externalRefs, [
      { system: 'lexflow', identifier: modeled[0].ruleId },
      { system: 'bacen-navigator', identifier: `${key}#${fragment}` },
    ]);
    assert.ok(m.edges.some(e => e.from === req.metadata.id && e.to === modeled[0].prdIds[0] && e.relation === 'governed-by'));
    assert.equal(m.scenarios.length, scenarios);
    assert.equal(s.validate().valid, true);
    const results = s.test();
    assert.equal(results.tests.length, scenarios);
    assert.equal(results.passed, true);
    assert.deepEqual(results.unboundScenarios, []);
    const cliTest = run(number, 'test', '--require-tests', '--require-bound-scenarios');
    assert.equal(cliTest.status, 0, cliTest.stderr + cliTest.stdout);
  });
}
test('RC 16 passes structural strict checks, not regulatory compliance', () => {
  assert.equal(run(16, 'validate', '--strict').status, 0);
});
test('RC 17 strict gate preserves ambiguity and narrative-only diagnostics', () => {
  const s = services(root(17)), v = s.validate(true);
  assert.equal(v.valid, false);
  assert.deepEqual(v.model.diagnostics.map(d => d.code).sort(), ['NARRATIVE_RULE', 'OPEN_QUESTION']);
  const q = v.model.artifacts.find(a => a.artifact.metadata.id === 'Q-RC17-A02').artifact;
  assert.equal(q.spec.blocking, true);
  assert.ok(catalog(17).rules.find(r => r.ruleId === 'bcb-rc-17-r03').ambiguityIds.includes('A-02'));
  assert.equal(run(17, 'validate', '--strict').status, 1);
});
