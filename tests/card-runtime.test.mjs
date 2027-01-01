// Runtime verification: every compiled card script must build its effect list
// without throwing. This catches malformed templates (for example a trigger with
// no event) that the Lua compiler alone cannot see.
import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';

process.env.DB_PATH = join(mkdtempSync(join(tmpdir(), 'dm-runtime-')), 'runtime.db');

const { loadScripts, listScripts } = await import('../src/game/scripting/registry.js');
const { compile } = await import('../src/game/scripting/builder.js');

test('every card script builds its effect list at runtime', async () => {
  await loadScripts({ log: false });
  const scripts = listScripts();
  assert.ok(scripts.length > 9000, 'the full script set is loaded');
  const failures = [];
  for (const def of scripts) {
    try {
      compile(def);
    } catch (error) {
      failures.push(`${def.id}: ${error.message}`);
    }
  }
  assert.deepEqual(failures, [], `scripts failed to build:\n${failures.slice(0, 20).join('\n')}`);
});
