// js2lua.mjs - AST-based transpiler: generated card scripts (JS) -> Lua card sources.
//
// Lua is the source of truth for card logic (see src/game/scripting/registry.js):
// every script must exist as lua/cards/<id>.lua and be compiled through the real
// Lua pipeline (tools/luajs). The generated modules in src/game/scripts/gen/<id>.js
// (from scripts/generate-effect-scripts.js) were produced directly as JS, skipping
// the Lua layer - this tool moves them back into Lua.
//
// Safety design: converts ONLY the constructs inventoried across the gen corpus
// (scripts/gen-inventory.mjs) and FAILS LOUDLY on anything else - a script is
// never silently approximated. Verification after conversion:
//   1. `npm run build:cards` compiles every Lua file through luaparse (445/445).
//   2. scripts/fingerprint-check.mjs diffs method/literal multisets between the
//      original gen JS and the Lua-compiled dist JS (must be equal).
//   3. npm run test:lua + tests/soak.mjs.
//
// Run: node scripts/js2lua.mjs --write   (writes lua/cards/<id>.lua)
import { readdirSync, readFileSync, writeFileSync, existsSync, mkdirSync } from 'fs';
import { join, resolve, dirname } from 'path';
import { createRequire } from 'module';
import { fileURLToPath } from 'url';

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const require = createRequire(join(ROOT, 'package.json'));
const acorn = require('acorn');
const { buildApiSpec } = require(join(ROOT, 'tools/luajs/api-spec.js'));

const GEN = resolve(ROOT, 'src/game/scripts/gen');
const LUA = resolve(ROOT, 'lua/cards');

const WRITE = process.argv.includes('--write');
const api = await buildApiSpec();
const apiMethods = api.methods;

// engine methods that MUTATE state: if one appears in a position that the
// transpiler evaluates twice (logical left / ?? left), fail loudly
const MUTATING = new Set(['sendToGrave', 'destroy', 'draw', 'mill', 'banish', 'toHand', 'toDeck', 'discard', 'shuffle', 'specialSummon', 'damage', 'heal', 'modifyStat', 'setFlag', 'addProp', 'changePosition', 'flipFaceUp', 'reveal', 'negate', 'negateAttack', 'log', 'selectCards', 'selectTargets', 'confirm', 'selectOption', 'selectPosition']);

const LUA_KEYWORDS = new Set(['and', 'or', 'not', 'nil', 'true', 'false', 'function', 'end', 'if', 'then', 'else', 'elseif', 'for', 'while', 'do', 'repeat', 'until', 'in', 'local', 'return', 'break', 'goto']);

class Fail extends Error {
  constructor(msg, file, node) {
    const loc = node?.loc?.start ? `:${node.loc.start.line}` : '';
    super(`${file}${loc}: ${msg}`);
  }
}

const files = readdirSync(GEN).filter((f) => f.endsWith('.js')).sort();
const report = { ok: 0, skipped: 0, failures: [], aconcat: 0, hoistedTernaries: 0 };

// ------------------------------------------------------------------ helpers
function luaString(s) {
  let out = '"';
  for (const ch of s) {
    const cp = ch.codePointAt(0);
    if (ch === '"') out += '\\"';
    else if (ch === '\\') out += '\\\\';
    else if (ch === '\n') out += '\\n';
    else if (ch === '\r') out += '\\r';
    else if (ch === '\t') out += '\\t';
    else if (cp >= 0x80) out += `\\u{${cp.toString(16)}}`;
    else out += ch;
  }
  return out + '"';
}

const ident = (name) => (LUA_KEYWORDS.has(name) ? `${name}_` : name);

// indent every line except the first by `pad`
function hang(lines, pad) {
  return lines.length === 1 ? lines : lines.map((l, i) => (i === 0 ? l : pad + l));
}

// join an expression's lines back into a string (they carry their own relative indent)
const flat = (lines) => lines.join('\n');

function stringy(node) {
  if (node.type === 'Literal' && typeof node.value === 'string') return true;
  if (node.type === 'TemplateLiteral') return true;
  if (node.type === 'CallExpression' && node.callee.type === 'MemberExpression' && !node.callee.computed) {
    const p = node.callee.property.name;
    if (['toLowerCase', 'toUpperCase', 'toString', 'toFixed', 'concat', 'join', 'slice', 'substring'].includes(p)) return true;
    if (node.callee.object.type === 'Identifier' && node.callee.object.name === 'String') return true;
  }
  if (node.type === 'CallExpression' && node.callee.type === 'Identifier' && node.callee.name === 'String') return true;
  if (node.type === 'MemberExpression' && !node.computed && node.property.name === 'name') return true;
  return false;
}

function numericish(node, ctx) {
  if (node.type === 'Literal' && typeof node.value === 'number') return true;
  if (node.type === 'BinaryExpression' && ['+', '-', '*', '/', '%'].includes(node.operator)) return true;
  if (node.type === 'CallExpression') {
    const c = node.callee;
    if (c.type === 'MemberExpression' && !c.computed && c.object.type === 'Identifier' && ['Number', 'Math'].includes(c.object.name)) return true;
    if (c.type === 'MemberExpression' && !c.computed && c.object.type === 'Identifier' && c.object.name === 'g'
      && ['flag', 'lp', 'deckCount', 'random'].includes(c.property.name)) return true;
  }
  if (node.type === 'MemberExpression' && !node.computed && ['atk', 'def', 'level', 'baseAtk', 'uid', 'count', 'length'].includes(node.property.name)) return true;
  if (node.type === 'Identifier' && ctx?.numNames?.has(node.name)) return true;
  return false;
}

// statically boolean-valued? (JS-truthiness divergences only occur elsewhere)
function boolish(n) {
  switch (n?.type) {
    case 'BinaryExpression': return ['===', '!==', '==', '!=', '<', '<=', '>', '>='].includes(n.operator);
    case 'UnaryExpression': return n.operator === '!';
    case 'LogicalExpression': return boolish(n.left) && boolish(n.right);
    case 'Literal': return typeof n.value === 'boolean';
    case 'CallExpression': {
      const c = n.callee;
      if (c.type === 'MemberExpression' && !c.computed) {
        return /^(is|can|has|in|typeIncludes|confirm|negate|every|some|includes|startsWith|endsWith)/.test(c.property.name);
      }
      return false;
    }
    default: return false;
  }
}

// condition position: wrap non-boolean-capable tests in truthy() for exact JS semantics
function condExpr(node, ctx) {
  const v = flat(hang(expr(node, ctx, 'cond'), '  '));
  return boolish(node) ? v : `truthy(${v})`;
}

function containsMutating(node) {
  let found = false;
  (function walk(n) {
    if (!n || typeof n !== 'object' || found) return;
    if (n.type === 'CallExpression' && n.callee.type === 'MemberExpression' && !n.callee.computed
      && n.callee.object.type === 'Identifier' && n.callee.object.name === 'g'
      && MUTATING.has(n.callee.property.name)) found = true;
    for (const k of Object.keys(n)) {
      if (['type', 'start', 'end', 'loc'].includes(k)) continue;
      const v = n[k];
      if (Array.isArray(v)) v.forEach((c) => c?.type && walk(c));
      else if (v?.type) walk(v);
    }
  })(node);
  return found;
}

// lua forbids `{...}.method()` / `{...}[i]` / `function(...)end()` - parenthesize literal bases
const parenIfLiteral = (base) => (base.startsWith('{ ') || base.startsWith('function(') ? `(${base})` : base);

// can the ternary middle operand be false/null? (unsafe for `cond and mid or els`)
function ternarySafeMid(node) {
  switch (node.type) {
    case 'Literal': return true;
    case 'TemplateLiteral': return true;
    case 'BinaryExpression': {
      if (node.operator === '+') {
        // string concat always yields a string (truthy); arithmetic yields a number
        if (stringy(node.left) || stringy(node.right)) return true;
        return ternarySafeMid(node.left) && ternarySafeMid(node.right);
      }
      return ['-', '*', '/', '<', '<=', '>', '>='].includes(node.operator)
        ? ternarySafeMid(node.left) && ternarySafeMid(node.right) : false; // == / !== yield booleans
    }
    case 'UnaryExpression': return node.operator === '-' || node.operator === '+' ? ternarySafeMid(node.argument) : false;
    case 'CallExpression':
      if (stringy(node)) return true;
      if (node.callee.type === 'MemberExpression' && !node.callee.computed
        && node.callee.object.type === 'Identifier' && ['Number', 'Math'].includes(node.callee.object.name)) return true;
      return false;
    default: return false;
  }
}

// ------------------------------------------------------------------ core
// expr(node, ctx) -> lines: string[]  (line 0 starts the expression;
// continuation lines are indented relative to where the caller places line 0)
function expr(node, ctx, parentKind = 'value') {
  const { file, srcOf } = ctx;
  const F = (msg, n) => { throw new Fail(msg, file, n || node); };
  const slice = (n) => srcOf(n.start, n.end);

  switch (node.type) {
    case 'Identifier':
      if (node.name === 'Boolean') {
        // .filter(Boolean): wrap as a real callback (bare `truthy` is not a value in the lua dialect)
        if (parentKind === 'arg') { const p = ctx.fresh('el'); return [`function(${p}) return truthy(${p}) end`]; }
        return ['truthy'];
      }
      if (node.name === 'undefined') return ['nil'];
      if (node.name === 'NaN') return ['(0 / 0)'];
      if (node.name === 'Infinity') return ['math.huge'];
      return [ident(node.name)];

    case 'Literal': {
      if (node.regex) F('regex literals not supported');
      if (typeof node.value === 'string') return [luaString(node.value)];
      if (typeof node.value === 'number') return [String(node.value)];
      if (typeof node.value === 'boolean') return [String(node.value)];
      if (node.value === null) return ['nil'];
      F('unsupported literal');
      return [''];
    }

    case 'AwaitExpression':
      return expr(node.argument, ctx, parentKind); // async inferred by the compiler

    case 'ArrayExpression': {
      if (node.elements.some((el) => el?.type === 'SpreadElement')) {
        // [...a, b, ...c] -> aconcat(a, { b }, c)
        report.aconcat++;
        const args = node.elements.map((el) => {
          if (el.type === 'SpreadElement') return flat(hang(expr(el.argument, ctx, 'spread'), '  '));
          return `{ ${flat(hang(expr(el, ctx), '  '))} }`;
        });
        return [`aconcat(${args.join(', ')})`];
      }
      const parts = node.elements.map((el) => {
        if (!el) F('elision (sparse arrays) not supported');
        return flat(hang(expr(el, ctx), '    '));
      });
      return [`{ ${parts.join(', ')} }`];
    }

    case 'ObjectExpression': {
      const items = node.properties.map((p) => {
        if (p.type !== 'Property' || p.computed) F('unsupported object property');
        if (p.key.type !== 'Identifier') F('non-identifier object key');
        return `${ident(p.key.name)} = ${flat(hang(expr(p.value, ctx, 'tablefield'), '    '))}`;
      });
      return [items.length ? `{ ${items.join(', ')} }` : '{}'];
    }

    case 'FunctionExpression':
    case 'ArrowFunctionExpression': {
      const params = node.params.map((p) => {
        if (p.type !== 'Identifier') F('only plain identifier params supported', p);
        return ident(p.name);
      });
      const inner = { ...ctx, used: new Set(ctx.used), numNames: new Set(ctx.numNames || []) };
      params.forEach((p) => inner.used.add(p));
      // reduce(fn, numericInit): the accumulator param is numeric
      if (ctx.pendingNumParams) for (const p of ctx.pendingNumParams) inner.numNames.add(p);
      if (node.body.type === 'BlockStatement') {
        const body = stmts(node.body.body, inner);
        const out = [`function(${params.join(', ')})`];
        for (const l of body) out.push(`  ${l}`);
        out.push('end');
        return out;
      }
      if (node.body.type === 'ConditionalExpression' && !ternarySafeMid(node.body.consequent)) {
        // unsafe ternary as the whole return value -> rewrite as if/else (lazy + exact)
        const cond = condExpr(node.body.test, inner);
        const mid = flat(hang(expr(node.body.consequent, inner), '  '));
        const els = flat(hang(expr(node.body.alternate, inner), '  '));
        const out = [`function(${params.join(', ')})`];
        out.push(`  if ${cond} then`);
        out.push(`    return ${mid}`);
        out.push('  else');
        out.push(`    return ${els}`);
        out.push('  end');
        out.push('end');
        return out;
      }
      const v = flat(hang(expr(node.body, inner), '  '));
      return [`function(${params.join(', ')}) return ${v} end`];
    }

    case 'CallExpression': {
      const c = node.callee;

      // reduce(fn, numericInit): mark the accumulator param numeric BEFORE the fn is emitted
      const isReduce = c.type === 'MemberExpression' && !c.computed && c.property.name === 'reduce'
        && node.arguments.length >= 2 && node.arguments[0].type === 'ArrowFunctionExpression'
        && node.arguments[0].params[0]?.type === 'Identifier'
        && numericish(node.arguments[1], ctx);
      if (isReduce) {
        ctx.pendingNumParams ??= new Set();
        ctx.pendingNumParams.add(node.arguments[0].params[0].name);
      }
      const argLines = node.arguments.map((a) => flat(hang(expr(a, ctx, 'arg'), '  ')));
      if (isReduce) ctx.pendingNumParams.delete(node.arguments[0].params[0].name);

      // g.method(...) -> g:method(...)  (async inference + API validation)
      if (c.type === 'MemberExpression' && !c.computed && c.object.type === 'Identifier' && c.object.name === 'g'
        && c.property.type === 'Identifier' && apiMethods.has(c.property.name)) {
        return [`g:${c.property.name}(${argLines.join(', ')})`];
      }
      // builder calls outside statement position: not in corpus
      if (c.type === 'MemberExpression' && !c.computed && c.object.type === 'Identifier' && c.object.name === 'c') {
        F(`unexpected builder call c.${c.property.name}() outside statement position`);
      }
      if (c.type === 'OptionalMemberExpression' || c.type === 'OptionalCallExpression') F('optional call not supported');

      if (c.type === 'MemberExpression') {
        // Math.floor(x) etc -> math.floor(x) (lua math library)
        if (!c.computed && c.object.type === 'Identifier' && c.object.name === 'Math' && c.property.type === 'Identifier') {
          return [`math.${c.property.name}(${argLines.join(', ')})`];
        }
        const base = parenIfLiteral(flat(hang(expr(c.object, ctx, 'callee'), '  ')));
        // JS Set ported as a dict table: seen.has(k) -> seen[k] ~= nil
        if (!c.computed && c.object.type === 'Identifier' && ctx.setNames?.has(c.object.name)) {
          if (c.property.name === 'has' && node.arguments.length === 1) {
            return [`${base}[${flat(hang(expr(node.arguments[0], ctx), '  '))}] ~= nil`];
          }
          F(`unsupported Set operation ".${c.property.name}()" (only .has in expressions)`);
        }
        if (c.computed) {
          return [`${base}[${flat(hang(expr(c.property, ctx), '  '))}](${argLines.join(', ')})`];
        }
        // dot passthrough: JS built-ins on arrays/strings/cards keep JS semantics
        return [`${base}.${c.property.name}(${argLines.join(', ')})`];
      }
      if (c.type === 'Identifier') {
        if (c.name === 'aconcat') return [`aconcat(${argLines.join(', ')})`];
        if (c.name === 'String') return [`tostring(${argLines.join(', ')})`];
        if (c.name === 'Number') return [`tonumber(${argLines.join(', ')})`];
        if (ctx.helpers?.has(c.name)) return [`${c.name}(${argLines.join(', ')})`]; // module-level helper
        F(`unknown bare function call "${c.name}"`);
        return [''];
      }
      F(`unsupported call target ${c.type}`);
      return [''];
    }

    case 'MemberExpression':
    case 'OptionalMemberExpression': {
      // Math.X -> math.X (lua math library)
      if (node.type === 'MemberExpression' && !node.computed && node.object.type === 'Identifier' && node.object.name === 'Math'
        && node.property.type === 'Identifier') {
        return [`math.${node.property.name}`];
      }
      // .length -> #expr
      if (node.type === 'MemberExpression' && !node.computed && node.property.type === 'Identifier' && node.property.name === 'length') {
        return [`#${flat(hang(expr(node.object, ctx, 'len'), '  '))}`];
      }
      // a?.b -> (a and a.b)
      if (node.type === 'OptionalMemberExpression') {
        const base = flat(hang(expr(node.object, ctx, 'optionalbase'), '  '));
        return node.computed
          ? [`${base} and ${base}[${flat(hang(expr(node.property, ctx), '  '))}]`]
          : [`${base} and ${base}.${node.property.name}`].map((l) => `(${l})`);
      }
      const base = parenIfLiteral(flat(hang(expr(node.object, ctx, 'member'), '  ')));
      if (node.computed) return indexAccess(node, ctx, base);
      return [`${base}.${node.property.name}`];
    }

    case 'UnaryExpression': {
      if (node.operator === '!') {
        const a = flat(hang(expr(node.argument, ctx, 'cond'), '  '));
        return boolish(node.argument) ? [`not (${a})`] : [`not truthy(${a})`];
      }
      if (node.operator === '-') return [`(-${flat(hang(expr(node.argument, ctx), '  '))})`];
      if (node.operator === '+') return expr(node.argument, ctx);
      F(`unsupported unary operator "${node.operator}"`);
      return [''];
    }

    case 'BinaryExpression': {
      const l = flat(hang(expr(node.left, ctx, 'binleft'), '  '));
      const r = flat(hang(expr(node.right, ctx, 'binright'), '  '));
      switch (node.operator) {
        case '===': case '==': return [`(${l} == ${r})`];
        case '!==': case '!=': return [`(${l} ~= ${r})`];
        case '<': case '<=': case '>': case '>=': case '-': case '*': case '/':
          return [`(${l} ${node.operator} ${r})`];
        case '+': {
          const isConcat = stringy(node.left) || stringy(node.right);
          if (!isConcat && !numericish(node.left, ctx) && !numericish(node.right, ctx)) {
            F(`ambiguous "+": ${slice(node).slice(0, 100)}`);
          }
          return [isConcat ? `(${l} .. ${r})` : `(${l} + ${r})`];
        }
        default:
          F(`unsupported binary operator "${node.operator}"`);
          return [''];
      }
    }

    case 'LogicalExpression': {
      const lNode = node.left;
      const l = flat(hang(expr(lNode, ctx, 'cond'), '  '));
      const r = flat(hang(expr(node.right, ctx), '  '));
      if (node.operator === '??') {
        // JS nullish coalescing: fall through only on null/undefined
        if (containsMutating(lNode)) F('mutating call in "??" left (would be evaluated twice)');
        if (containsCall(lNode)) return iifeSingleEval(lNode, node.right, ctx, 'nullish');
        return [`(${l} ~= nil and ${l} or ${r})`];
      }
      if (containsMutating(lNode)) F(`mutating call in "${node.operator}" left (would be evaluated twice)`);
      if (boolish(lNode)) return [`(${l} ${node.operator === '&&' ? 'and' : 'or'} ${r})`];
      // non-boolean left: use full JS truthiness (0/""/NaN are falsy in JS)
      if (node.operator === '&&') return [`(truthy(${l}) and (${r}))`];
      if (containsCall(lNode)) return iifeSingleEval(lNode, node.right, ctx, 'or');
      return [`(truthy(${l}) and ${l} or (${r}))`];
    }

    case 'ConditionalExpression': {
      const cond = condExpr(node.test, ctx);
      const mid = flat(hang(expr(node.consequent, ctx), '  '));
      const els = flat(hang(expr(node.alternate, ctx), '  '));
      if (ternarySafeMid(node.consequent)) return [`(${cond} and ${mid} or ${els})`];
      if (!['return', 'localinit', 'assign'].includes(parentKind)) {
        F(`unsafe ternary in unsupported position: ${slice(node).slice(0, 100)}`);
      }
      const t = ctx.fresh('tern');
      ctx.hoists.push([
        `local ${t}`,
        `if ${cond} then`,
        `  ${t} = ${mid}`,
        'else',
        `  ${t} = ${els}`,
        'end',
      ]);
      report.hoistedTernaries++;
      return [t];
    }

    case 'NewExpression': {
      if (node.callee.type === 'Identifier' && node.callee.name === 'Set' && !node.arguments.length) {
        return ['{}']; // string-keyed set -> dict table (seen[r] = true / seen[r] ~= nil)
      }
      F(`unsupported constructor "new ${slice(node.callee)}"`);
      return [''];
    }

    case 'ChainExpression':
      return expr(node.expression, ctx, parentKind);

    case 'SpreadElement': F('spread outside array literal'); return [''];
    case 'SequenceExpression': F('sequence expressions not supported'); return [''];
    case 'ThisExpression': F('"this" not supported'); return [''];
    default:
      F(`unsupported expression ${node.type}`);
      return [''];
  }
}

// statement-level Set.add(k) -> seen[k] = true
function maybeSetAdd(s, ctx) {
  if (s.type !== 'ExpressionStatement' || s.expression.type !== 'CallExpression') return false;
  const c = s.expression.callee;
  if (c.type === 'MemberExpression' && !c.computed && c.object.type === 'Identifier'
    && ctx.setNames?.has(c.object.name) && c.property.name === 'add' && s.expression.arguments.length === 1) {
    return [`${ident(c.object.name)}[${flat(hang(expr(s.expression.arguments[0], ctx), '  '))}] = true`];
  }
  return false;
}

// does the expression contain any call at all? (single-eval guard)
function containsCall(node) {
  let found = false;
  (function walk(n) {
    if (!n || typeof n !== 'object' || found) return;
    if (n.type === 'CallExpression' || n.type === 'NewExpression') found = true;
    for (const k of Object.keys(n)) {
      if (['type', 'start', 'end', 'loc'].includes(k)) continue;
      const v = n[k];
      if (Array.isArray(v)) v.forEach((c) => c?.type && walk(c));
      else if (v?.type) walk(v);
    }
  })(node);
  return found;
}

// `f() || fallback` / `f() ?? fallback` with a call left: evaluate ONCE via IIFE
function iifeSingleEval(lNode, rNode, ctx, kind) {
  const l = flat(hang(expr(lNode, ctx, 'cond'), '  '));
  const r = flat(hang(expr(rNode, ctx), '  '));
  const t = ctx.fresh('v');
  const test = kind === 'nullish' ? `${t} ~= nil` : `truthy(${t})`;
  return [
    '(function()',
    `  local ${t} = ${l}`,
    `  if ${test} then`,
    `    return ${t}`,
    '  else',
    `    return (${r})`,
    '  end',
    'end)()',
  ];
}

// every use of the loop variable must be exactly `arr[i]` (computed index) for a 1-based loop
function loopVarOnlyIndex(bodyNode, name) {
  let allIndex = true;
  let seen = 0;
  (function walk(n, parent, key) {
    if (!n || typeof n !== 'object' || !allIndex) return;
    if (n.type === 'Identifier' && n.name === name) {
      seen++;
      if (!(parent?.type === 'MemberExpression' && parent.computed && key === 'property')) allIndex = false;
      return;
    }
    for (const k of Object.keys(n)) {
      if (['type', 'start', 'end', 'loc'].includes(k)) continue;
      const v = n[k];
      if (Array.isArray(v)) v.forEach((c) => c?.type && walk(c, n, k));
      else if (v?.type) walk(v, n, k);
    }
  })(bodyNode, null, null);
  return allIndex && seen > 0;
}

// JS t[prop] (0-based) -> Lua t[prop + 1] (1-based); t[X.length - 1] -> t[#X]
function indexAccess(node, ctx, base) {
  const { file, srcOf } = ctx;
  const p = node.property;
  const F = (msg, n) => { throw new Fail(msg, file, n || node); };
  // 1-based loop variable: use as-is
  if (p.type === 'Identifier' && ctx.oneBased?.has(p.name)) return [`${base}[${ident(p.name)}]`];
  if (p.type === 'BinaryExpression' && p.operator === '-'
    && p.right.type === 'Literal' && p.right.value === 1
    && p.left.type === 'MemberExpression' && !p.left.computed && p.left.property.name === 'length'
    && srcOf(p.left.object.start, p.left.object.end) === srcOf(node.object.start, node.object.end)) {
    return [`${base}[#${base}]`];
  }
  if (p.type === 'Literal' && typeof p.value === 'number') return [`${base}[${p.value + 1}]`];
  return [`${base}[(${flat(hang(expr(p, ctx), '  '))}) + 1]`];
}

// ------------------------------------------------------------------ statements
// stmts(body, ctx) -> string[] (raw lines, caller indents)
function stmts(body, ctx) {
  const out = [];
  for (const s of body) stmt(s, ctx, out);
  return out;
}

function stmt(s, ctx, out) {
  const { file, srcOf } = ctx;
  const F = (msg, n) => { throw new Fail(msg, file, n || s); };

  const emit = (lines) => {
    for (const h of ctx.hoists.splice(0)) out.push(...h);
    out.push(...lines);
  };
  const bodyIndent = (lines) => lines.map((l) => `  ${l}`);

  switch (s.type) {
    case 'VariableDeclaration': {
      if (s.declarations.length !== 1) F('multi declarators not supported');
      const d = s.declarations[0];
      if (d.id.type !== 'Identifier') F('destructuring not supported');
      if (d.init?.type === 'NewExpression' && d.init.callee.name === 'Set') {
        const name = ident(d.id.name);
        (ctx.setNames ??= new Set()).add(d.id.name);
        ctx.used.add(name);
        emit([`local ${name} = {}`]);
        return;
      }
      if (d.init?.type === 'ConditionalExpression') {
        const cond = condExpr(d.init.test, ctx);
        const mid = flat(hang(expr(d.init.consequent, ctx), '  '));
        const els = flat(hang(expr(d.init.alternate, ctx), '  '));
        const name = ident(d.id.name);
        if (ternarySafeMid(d.init.consequent)) emit([`local ${name} = (${cond} and ${mid} or ${els})`]);
        else {
          report.hoistedTernaries++;
          emit([
            `local ${name}`,
            `if ${cond} then`,
            `  ${name} = ${mid}`,
            'else',
            `  ${name} = ${els}`,
            'end',
          ]);
        }
        return;
      }
      const name = ident(d.id.name);
      const init = d.init ? flat(hang(expr(d.init, ctx, 'localinit'), '  ')) : 'nil';
      emit([`local ${name} = ${init}`]);
      return;
    }

    case 'ExpressionStatement': {
      const e = s.expression;
      // builder statement: c.kind({...}) -> c:kind{ ... }  (colon + table call:
      // required for effect registration + meta description extraction)
      if (e.type === 'CallExpression' && e.callee.type === 'MemberExpression' && !e.callee.computed
        && e.callee.object.type === 'Identifier' && e.callee.object.name === 'c'
        && e.callee.property.type === 'Identifier') {
        if (e.arguments.length !== 1 || e.arguments[0].type !== 'ObjectExpression') F('builder call needs one object argument');
        const kind = e.callee.property.name;
        const lines = [`c:${kind}{`];
        for (const p of e.arguments[0].properties) {
          if (p.type !== 'Property' || p.computed || p.key.type !== 'Identifier') F('unsupported builder field');
          const v = flat(hang(expr(p.value, ctx, 'tablefield'), '    '));
          const fieldLines = hang([v], '    ').map((l, i) => (i === 0 ? `  ${ident(p.key.name)} = ${l}` : l));
          lines.push(...fieldLines.map((l) => `${l},`));
        }
        lines.push('}');
        emit(lines);
        return;
      }
      if (e.type === 'AssignmentExpression') { assign(e, ctx, emit, F); return; }
      const setAdd = maybeSetAdd(s, ctx);
      if (setAdd) { emit(setAdd); return; }
      emit(expr(e, ctx, 'stmt'));
      return;
    }

    case 'ReturnStatement': {
      if (!s.argument) { emit(['return']); return; }
      emit([`return ${flat(hang(expr(s.argument, ctx, 'return'), '  '))}`]);
      return;
    }

    case 'IfStatement': {
      emitIf(s, ctx, out, emit, bodyIndent, F, 'if');
      return;
    }

    case 'ForOfStatement': {
      if (s.left.type !== 'VariableDeclaration' || s.left.declarations.length !== 1
        || s.left.declarations[0].id.type !== 'Identifier') F('unsupported for-of left side');
      const name = ident(s.left.declarations[0].id.name);
      const inner = { ...ctx, used: new Set(ctx.used) };
      inner.used.add(name);
      const it = flat(hang(expr(s.right, inner, 'localinit'), '  '));
      const lines = [`for _, ${name} in ipairs(${it}) do`];
      lines.push(...bodyIndent(bodyOf(s.body, ctx, inner, F)));
      lines.push('end');
      emit(lines);
      return;
    }

    case 'ForStatement': {
      // supported numeric shapes: let i = 0; i < X.length; i++   /   let i = 0; i < N; i++
      const init = s.init, test = s.test, update = s.update;
      if (!init || init.type !== 'VariableDeclaration' || init.declarations.length !== 1) F('unsupported for init');
      const d = init.declarations[0];
      if (d.id.type !== 'Identifier' || d.init?.type !== 'Literal' || d.init.value !== 0) F('unsupported for init (only let i = 0)');
      if (!update || update.type !== 'UpdateExpression' || update.operator !== '++') F('unsupported for update (only i++)');
      const name = ident(d.id.name);
      const inner = { ...ctx, used: new Set(ctx.used) };
      inner.used.add(name);
      const isLenTest = test?.type === 'BinaryExpression' && test.operator === '<'
        && test.right.type === 'MemberExpression' && !test.right.computed && test.right.property.name === 'length';
      const isNumTest = test?.type === 'BinaryExpression' && test.operator === '<'
        && test.right.type === 'Literal' && typeof test.right.value === 'number';
      if (isLenTest || isNumTest) {
        if (update.argument.name !== d.id.name) F('for update must increment the loop variable');
        // if the loop variable is ONLY used as arr[i] (an index), emit a natural
        // 1-based lua loop (`for i = 1, N do ... arr[i]`) instead of a 0-based one
        const onlyIndex = loopVarOnlyIndex(s.body, d.id.name);
        let limit;
        if (isLenTest) {
          const arr = flat(hang(expr(test.right.object, inner, 'len'), '  '));
          limit = onlyIndex ? arr : `${arr} - 1`; // #X
        } else {
          limit = onlyIndex ? String(test.right.value) : `${test.right.value} - 1`;
        }
        const bodyCtx = onlyIndex
          ? { ...inner, oneBased: new Set([...(inner.oneBased || []), d.id.name]) }
          : inner;
        const start = onlyIndex ? 1 : 0;
        const lines = [`for ${name} = ${start}, ${limit} do`];
        lines.push(...bodyIndent(bodyOf(s.body, ctx, bodyCtx, F)));
        lines.push('end');
        emit(lines);
        return;
      }
      // anything else (compound tests like "i < 6 && ex.length") -> while loop
      if (test?.type !== 'BinaryExpression' && test?.type !== 'LogicalExpression') F('unsupported for test shape');
      const cond = condExpr(test, inner);
      const lines = [`local ${name} = 0`];
      lines.push(`while ${cond} do`);
      lines.push(...bodyIndent(bodyOf(s.body, ctx, inner, F)));
      lines.push(`  ${name} = ${name} + 1`);
      lines.push('end');
      emit(lines);
      return;
    }

    case 'WhileStatement': {
      const cond = condExpr(s.test, ctx);
      const lines = [`while ${cond} do`];
      lines.push(...bodyIndent(bodyOf(s.body, ctx, ctx, F)));
      lines.push('end');
      emit(lines);
      return;
    }

    case 'BreakStatement': emit(['break']); return;
    case 'BlockStatement': emit(stmts(s.body, ctx)); return;

    case 'AssignmentStatement':
      F('bare lua assignment statement should not appear');
      return;

    default:
      F(`unsupported statement ${s.type}`);
  }
}

function assign(a, ctx, emit, F) {
  if (a.operator !== '=' && a.operator !== '+=') F(`unsupported assignment operator "${a.operator}"`);
  if (a.left.type !== 'Identifier' && a.left.type !== 'MemberExpression') F('unsupported assignment target');
  const rhs = flat(hang(expr(a.right, ctx, 'assign'), '  '));
  const lhs = a.left.type === 'Identifier'
    ? ident(a.left.name)
    : flat(hang(expr(a.left, ctx, 'member'), '  '));
  emit([a.operator === '+=' ? `${lhs} = ${lhs} + ${rhs}` : `${lhs} = ${rhs}`]);
}

// for/while body: BlockStatement or a single statement
function bodyOf(node, ctx, inner, F) {
  if (node.type === 'BlockStatement') return stmts(node.body, inner);
  return stmts([node], inner);
}

// if / elseif / else chain (acorn: consequent + alternate, alternate may nest)
function emitIf(node, ctx, out, emit, bodyIndent, F, word) {
  const lines = [];
  lines.push(`${word} ${condExpr(node.test, ctx)} then`);
  lines.push(...bodyIndent(bodyOf(node.consequent, ctx, ctx, F)));
  let alt = node.alternate;
  while (alt?.type === 'IfStatement') {
    lines.push(`elseif ${condExpr(alt.test, ctx)} then`);
    lines.push(...bodyIndent(bodyOf(alt.consequent, ctx, ctx, F)));
    alt = alt.alternate;
  }
  if (alt) {
    lines.push('else');
    lines.push(...bodyIndent(bodyOf(alt, ctx, ctx, F)));
  }
  lines.push('end');
  emit(lines);
}

// ------------------------------------------------------------------ module
function convert(id, file, src) {
  const ast = acorn.parse(src, { ecmaVersion: 2022, sourceType: 'module', locations: true });
  const exported = ast.body.find((n) => n.type === 'ExportDefaultDeclaration');
  if (!exported) throw new Fail('no export default', file);
  const call = exported.declaration;
  if (call.type !== 'CallExpression' || call.callee.type !== 'Identifier' || call.callee.name !== 'defineCard') {
    throw new Fail('expected defineCard(...)', file);
  }
  const [idNode, builderNode, optsNode] = call.arguments;
  if (!idNode || idNode.type !== 'Literal' || idNode.value !== id) throw new Fail('id mismatch', file);
  if (optsNode?.type !== 'ObjectExpression') throw new Fail('missing options object', file);
  const nameProp = optsNode.properties.find((p) => p.key.name === 'name');
  const cardName = nameProp?.value?.value;
  if (builderNode.type !== 'ArrowFunctionExpression' || builderNode.params.length !== 1 || builderNode.params[0].name !== 'c') {
    throw new Fail('builder must be (c) => {...}', file);
  }

  const ctx = {
    file,
    srcOf: (a, b) => src.slice(a, b),
    used: new Set(['g', 'c', 'self']),
    hoists: [],
    helpers: new Set(),
    fresh: (base) => {
      let n = `${base}_1`;
      let i = 1;
      while (ctx.used.has(n)) n = `${base}_${++i}`;
      ctx.used.add(n);
      return n;
    },
  };

  // module-level helpers (const NAME = (g, t) => ... before the export)
  const helperLines = [];
  for (const s of ast.body) {
    if (s.type === 'ExportDefaultDeclaration' || s.type === 'ImportDeclaration') continue;
    if (s.type === 'VariableDeclaration' && s.declarations.length === 1
      && s.declarations[0].id.type === 'Identifier'
      && (s.declarations[0].init?.type === 'ArrowFunctionExpression' || s.declarations[0].init?.type === 'FunctionExpression')) {
      const fn = s.declarations[0].init;
      const rawName = s.declarations[0].id.name;
      const name = ident(rawName);
      ctx.used.add(name);
      ctx.helpers.add(rawName);
      const inner = { ...ctx, used: new Set(ctx.used), numNames: new Set() };
      const params = fn.params.map((p) => {
        if (p.type !== 'Identifier') throw new Fail('helper params must be identifiers', file, p);
        return ident(p.name);
      });
      params.forEach((p) => inner.used.add(p));
      if (fn.body.type !== 'BlockStatement') {
        const v = flat(hang(expr(fn.body, inner), '  '));
        helperLines.push(`local function ${name}(${params.join(', ')}) return ${v} end`);
      } else {
        const helperBody = stmts(fn.body.body, inner);
        helperLines.push(`local function ${name}(${params.join(', ')})`);
        helperLines.push(...helperBody.map((l) => `  ${l}`));
        helperLines.push('end');
      }
      continue;
    }
    throw new Fail(`unsupported module-level statement ${s.type}`, file, s);
  }

  const lines = stmts(builderNode.body.body, ctx);
  if (ctx.hoists.length) throw new Fail('unconsumed hoists', file);

  const head = `-- GENERATED from src/game/scripts/gen/${id}.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).`;
  const body = [...helperLines, ...lines].map((l) => `  ${l}`).join('\n');
  return `${head}\ncard(${id}, ${luaString(String(cardName ?? ''))}, function(c)\n${body}\nend)\n`;
}

// ------------------------------------------------------------------ main
mkdirSync('/tmp/js2lua-orig', { recursive: true });
for (const f of files) {
  const id = parseInt(f, 10);
  const src = readFileSync(join(GEN, f), 'utf8');
  if (existsSync(join(LUA, `${id}.lua`))) { report.skipped++; continue; }
  try {
    const lua = convert(id, f, src);
    report.ok++;
    if (WRITE) writeFileSync(join(LUA, `${id}.lua`), lua);
    writeFileSync(`/tmp/js2lua-orig/${id}.js`, src); // for fingerprint-check.mjs
    if (!WRITE && report.ok <= 2) console.log(`--- ${id}.lua (preview) ---\n${lua}`);
  } catch (e) {
    const at = (e.stack || '').split('\n').slice(1, 3).map((l) => l.trim()).join(' <- ');
    report.failures.push(`${e.message}  [${at}]`);
  }
}

console.log(`converted: ${report.ok}  skipped(existing lua): ${report.skipped}  aconcat: ${report.aconcat}  hoisted ternaries: ${report.hoistedTernaries}`);
if (report.failures.length) {
  console.log(`FAILURES: ${report.failures.length}`);
  report.failures.slice(0, 40).forEach((m) => console.log('  ✗ ' + m));
  if (report.failures.length > 40) console.log(`  … +${report.failures.length - 40} more`);
  process.exit(1);
}
console.log(WRITE ? 'written to lua/cards/' : 'DRY RUN - pass --write to write files');
