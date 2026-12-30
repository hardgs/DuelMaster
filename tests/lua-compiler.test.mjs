import test from 'node:test';
import assert from 'node:assert/strict';
import { pathToFileURL } from 'url';
import { resolve } from 'path';
import { compileLua, LuaCompileError } from '../tools/luajs/compile.js';
import { buildApiSpec } from '../tools/luajs/api-spec.js';

const ROOT = resolve(import.meta.dirname, '..');
const api = await buildApiSpec();

// Compile a card whose operation we call directly, return { run(g) , code }
async function load(body, extra = '') {
  const src = `${extra}\ncard(1, "T", function(c)\n c:activate{ operation = function(g)\n${body}\n end }\nend)`;
  const { code } = compileLua(src, { file: 't.lua', api });
  const fixed = code
    .replace("'../../../scripting/define.js'", `'${pathToFileURL(resolve(ROOT, 'src/game/scripting/define.js'))}'`)
    .replace("'../../../scripting/lua-rt.js'", `'${pathToFileURL(resolve(ROOT, 'src/game/scripting/lua-rt.js'))}'`);
  const mod = await import('data:text/javascript;base64,' + Buffer.from(fixed).toString('base64'));
  let op;
  mod.default.build({ activate: (spec) => { op = spec.operation; } });
  return { run: (g) => op(g), code };
}
const rec = () => { const out = []; return { out, g: { log: (x) => out.push(x), items: [10, 20, 30], n: 5, selectCards: async () => ['picked'], confirm: async () => true } }; };

test('truthiness: 0 and "" are truthy, nil/false are not', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    if 0 then g:log("zero") end
    if "" then g:log("empty") end
    if nil then g:log("nil") end
    if false then g:log("false") end
    if not nil then g:log("notnil") end`);
  await run(g);
  assert.deepEqual(out, ['zero', 'empty', 'notnil']);
});

test('arrays are 1-based', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    local t = {10, 20, 30}
    g:log(t[1]) g:log(t[3]) g:log(#t)
    local i = 2
    g:log(t[i])
    g:log(g.items[2])`);
  await run(g);
  assert.deepEqual(out, [10, 30, 3, 20, 20]);
});

test('and/or return operands like Lua', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    local a = nil or 5
    local b = 0 or 7
    local c2 = false and 1
    local d = 3 and 4
    g:log(a) g:log(b) g:log(c2) g:log(d)`);
  await run(g);
  assert.deepEqual(out, [5, 0, false, 4]);
});

test('loops: numeric, ipairs, pairs, while, repeat, break', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    for i = 1, 3 do g:log(i) end
    for i = 3, 1, -1 do g:log(i) end
    for idx, v in ipairs(g.items) do g:log(idx * 100 + v) end
    local d = {}
    d.x = 1 d.y = 2
    local sum = 0
    for k, v in pairs(d) do sum = sum + v end
    g:log(sum)
    local n = 0
    while n < 10 do n = n + 1 if n == 4 then break end end
    g:log(n)
    repeat n = n + 1 until n >= 6
    g:log(n)`);
  await run(g);
  assert.deepEqual(out, [1, 2, 3, 3, 2, 1, 110, 220, 330, 3, 4, 6]);
});

test('tables: append, insert, remove, length, nested records', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    local t = {}
    t[#t + 1] = "a"
    table.insert(t, "b")
    table.insert(t, 1, "z")
    g:log(#t) g:log(t[1]) g:log(table.remove(t)) g:log(#t)
    local r = {atk = 500, def = {1, 2}}
    g:log(r.atk + r.def[2])`);
  await run(g);
  assert.deepEqual(out, [3, 'z', 'b', 2, 502]);
});

test('operators: concat, floor div, modulo, power, comparisons', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    g:log("a" .. 1 .. "b")
    g:log(7 // 2) g:log(-7 % 3) g:log(2 ^ 3)
    g:log(1 ~= 2) g:log(nil == nil)
    g:log(math.max(1, 9, 3)) g:log(tostring(12) .. "!")`);
  await run(g);
  assert.deepEqual(out, ['a1b', 3, 2, 8, true, true, 9, '12!']);
});

test('local functions, closures, recursion, scope shadowing', async () => {
  const { out, g } = rec();
  const { run } = await load(`
    local function fact(n) if n <= 1 then return 1 end return n * fact(n - 1) end
    local x = 1
    do local x = 2 g:log(x) end
    g:log(x)
    g:log(fact(5))
    local fns = {}
    for i = 1, 3 do fns[#fns + 1] = function() return i end end
    g:log(fns[1]() + fns[3]())`);
  await run(g);
  assert.deepEqual(out, [2, 1, 120, 4]);
});

test('async inference: selectCards makes functions async, callers await', async () => {
  const { out, g } = rec();
  const { run, code } = await load(`
    local function ask() return g:selectCards{min = 1} end
    local got = ask()
    g:log(got[1])
    if g:confirm(1, "ok?") then g:log("yes") end`);
  await run(g);
  assert.match(code, /async/);
  assert.deepEqual(out, ['picked', 'yes']);
});

test('compile errors carry file:line:col and are specific', () => {
  const bad = (body) => assert.throws(() => compileLua(`card(1,"T",function(c) c:activate{operation=function(g)\n${body}\nend} end)`, { file: 'x.lua', api }), LuaCompileError);
  bad('g:notARealMethod()');
  bad('local a, b = f()');
  bad('goto done');
  bad('undefinedGlobal = 1');
  bad('local t = {1, a = 2}');
  assert.throws(() => compileLua(`card(1,"T",function(c) c:activate{condition=function(g) return g:confirm(1,"x") end} end)`, { api }), /must be synchronous/);
  try { compileLua('card(1,"T",function(c)\n c:bogus{}\nend)', { file: 'e.lua', api }); } catch (e) { assert.match(e.message, /e\.lua:2:/); }
});
