// Lua -> JavaScript compiler for card scripts.
//
// Pipeline:  Lua source --luaparse--> AST --analyze (scopes, async inference, validation)--> codegen --> ES module
// The game never sees Lua: it loads the generated modules. See docs/SCRIPTING.md for the supported subset.
import luaparse from 'luaparse';

// Calls that suspend (they ask a player something). Functions containing them become `async`.
export const ASYNC_METHODS = new Set(['selectCards', 'selectTargets', 'confirm', 'selectOption', 'selectPosition']);
// Callbacks the engine calls synchronously: they may not (transitively) ask the player anything.
const SYNC_KEYS = new Set(['condition', 'filter', 'appliesTo']);
const BUILDER_METHODS = new Set(['activate', 'ignition', 'quick', 'trigger', 'continuous']);
const JS_RESERVED = new Set(['abstract', 'arguments', 'await', 'boolean', 'byte', 'catch', 'char', 'class', 'const', 'continue', 'debugger', 'default', 'delete', 'double', 'enum', 'eval', 'export', 'extends', 'final', 'finally', 'float', 'for', 'goto', 'implements', 'import', 'in', 'instanceof', 'int', 'interface', 'let', 'long', 'native', 'new', 'null', 'package', 'private', 'protected', 'public', 'short', 'static', 'super', 'switch', 'synchronized', 'this', 'throw', 'throws', 'transient', 'try', 'typeof', 'var', 'void', 'volatile', 'with', 'yield', 'undefined', 'NaN', 'Infinity', 'Math', 'String', 'Number', 'Object', 'Array', 'Date', 'JSON', 'Error', 'Promise', 'T', 'len', 'idx', 'setIdx', 'mod', 'tostr', 'tonum', 'typeOf', 'fail', 'assert_', 'pairsOf', 'tsort', 'rnd', 'fmt', 'aconcat', 'truthy', 'defineCard']);

export class LuaCompileError extends Error {
  constructor(message, node, file) {
    const loc = node?.loc?.start;
    super(`${file || 'script'}${loc ? `:${loc.line}:${loc.column + 1}` : ''}: ${message}`);
    this.name = 'LuaCompileError';
  }
}

class Scope {
  constructor(parent, fn) { this.parent = parent; this.fn = fn; this.vars = new Map(); }
  lookup(name) { for (let s = this; s; s = s.parent) if (s.vars.has(name)) return s.vars.get(name); return null; }
}

function parseLua(source, file) {
  try {
    return luaparse.parse(source, { luaVersion: '5.3', locations: true, encodingMode: 'pseudo-latin1', comments: false });
  } catch (e) {
    throw new LuaCompileError(String(e.message).replace(/^\[\d+:\d+\]\s*/, ''), { loc: { start: { line: e.line, column: (e.column || 1) - 1 } } }, file);
  }
}

// kit: { functions: Set<string>, async: Set<string> } for the shared Lua helper library (lua/lib/card-kit.lua)
export function compileLua(source, { file = 'script.lua', api = null, kit = null } = {}) {
  return new Compiler(parseLua(source, file), { file, api, kit }).run();
}

// Shared Lua library (no card() call): every top-level `local function` is exported to JS.
export function compileLibrary(source, { file = 'lib.lua', api = null } = {}) {
  return new Compiler(parseLua(source, file), { file, api, library: true }).run();
}

class Compiler {
  constructor(ast, { file, api, kit = null, library = false }) {
    this.ast = ast;
    this.file = file;
    this.api = api; // { methods:Set, props:Set } for validation (optional)
    this.kit = kit; // shared Lua helper library namespace (`kit.<name>(...)`)
    this.library = library;
    this.usedKit = new Set();
    this.fns = [];
    this.usedRt = new Set();
    this.names = new Map(); // jsName -> count, for unique names per module
    this.meta = { id: null, name: null, effects: [] };
    this.warnings = [];
  }
  err(msg, node) { throw new LuaCompileError(msg, node, this.file); }

  runLibrary() {
    const top = this.ast.body;
    const root = new Scope(null, null);
    for (const s of top) this.analyzeStmt(s, root, null);
    this.solveAsync();
    const exports = [];
    for (const s of top) {
      if (s.type === 'FunctionDeclaration' && s.isLocal && s.identifier?.binding) exports.push(s.identifier.binding);
    }
    this.cur = { tempNames: [] };
    const body = [];
    for (const s of top) {
      if (s.type === 'ReturnStatement') this.err('top-level return is not allowed', s);
      body.push(this.stmt(s, 0, null));
    }
    const imports = [];
    if (this.usedRt.size) imports.push(`import { ${[...this.usedRt].sort().join(', ')} } from '../../scripting/lua-rt.js';`);
    const modTemps = this.cur.tempNames.length ? `let ${this.cur.tempNames.join(', ')};\n` : '';
    const names = exports.map((b) => b.js);
    const asyncNames = exports.filter((b) => b.fnNode?.fnInfo?.isAsync).map((b) => b.js);
    const code = `// GENERATED from ${this.file} by tools/luajs - shared card-script library\n${imports.join('\n')}\n\n${modTemps}${body.join('\n')}\n\nexport { ${names.join(', ')} };\n`;
    return { code, meta: this.meta, warnings: this.warnings, exports: names, asyncNames };
  }

  run() {
    if (this.library) return this.runLibrary();
    // ---- top level shape: [helpers...] card(id, "name", function(c) ... end)
    const top = this.ast.body;
    const cardCall = top.find((s) => s.type === 'CallStatement' && s.expression.type === 'CallExpression' && s.expression.base.type === 'Identifier' && s.expression.base.name === 'card');
    if (!cardCall) this.err('script must call card(<id>, "<name>", function(c) ... end)', this.ast);
    if (top.filter((s) => s === cardCall).length !== 1) this.err('only one card(...) call per file', cardCall);
    const args = cardCall.expression.arguments;
    if (args.length !== 3 || args[0].type !== 'NumericLiteral' || args[1].type !== 'StringLiteral' || args[2].type !== 'FunctionDeclaration') {
      this.err('card() takes (id: number, name: string, builder: function)', cardCall);
    }
    this.meta.id = args[0].value;
    this.meta.name = strValue(args[1]);

    // ---- analysis
    const root = new Scope(null, null);
    for (const s of top) if (s !== cardCall) this.analyzeStmt(s, root, null);
    this.analyzeFn(args[2], root, null);
    this.solveAsync();
    this.checkSyncCallbacks();

    // ---- codegen
    this.cur = { tempNames: [] }; // module-level temporaries
    const body = [];
    for (const s of top) {
      if (s === cardCall) continue;
      if (s.type === 'ReturnStatement') this.err('top-level return is not allowed', s);
      body.push(this.stmt(s, 0, null));
    }
    const builder = this.fnExpr(args[2], 0, true);
    const imports = [`import { defineCard } from '../../../scripting/define.js';`];
    if (this.usedRt.size) imports.push(`import { ${[...this.usedRt].sort().join(', ')} } from '../../../scripting/lua-rt.js';`);
    if (this.usedKit.size) imports.push(`import { ${[...this.usedKit].sort().join(', ')} } from '../kit.js';`);
    const modTemps = this.cur.tempNames.length ? `let ${this.cur.tempNames.join(', ')};\n` : '';
    const code = `// GENERATED from ${this.file} by tools/luajs - do not edit\n${imports.join('\n')}\n\n${modTemps}${body.join('\n')}${body.length ? '\n' : ''}export default defineCard(${this.meta.id}, ${builder}, { name: ${JSON.stringify(this.meta.name)} });\n`;
    return { code, meta: this.meta, warnings: this.warnings };
  }

  // =================================================================== analysis
  newFn(node, parent) {
    const fn = { node, parent, direct: false, calls: new Set(), isAsync: false, temps: 0, syncKey: null };
    node.fnInfo = fn;
    this.fns.push(fn);
    return fn;
  }

  declare(scope, name, node, extra = {}) {
    const b = { name, js: this.uniqueName(name, scope), node, ...extra };
    scope.vars.set(name, b);
    return b;
  }

  // JS `let` cannot be redeclared in a scope and cannot read an outer variable of the same name in its own
  // initialiser (TDZ), so every local gets a name that no visible variable already uses.
  uniqueName(name, scope) {
    const base = JS_RESERVED.has(name) || /^\$/.test(name) ? `${name}$` : name;
    const taken = (js) => { for (let s = scope; s; s = s.parent) for (const v of s.vars.values()) if (v.js === js) return true; return false; };
    let candidate = base;
    for (let i = 2; taken(candidate); i++) candidate = `${base}$${i}`;
    return candidate;
  }

  analyzeStmt(s, scope, fn) {
    switch (s.type) {
      case 'LocalStatement': {
        s.init.forEach((e) => this.analyzeExpr(e, scope, fn));
        s.variables.forEach((v, i) => {
          const init = s.init[i];
          const b = this.declare(scope, v.name, v, { fnNode: init && init.type === 'FunctionDeclaration' ? init : null, emptyTable: !!(init && init.type === 'TableConstructorExpression' && init.fields.length === 0) });
          v.binding = b;
        });
        break;
      }
      case 'AssignmentStatement':
        s.init.forEach((e) => this.analyzeExpr(e, scope, fn));
        s.variables.forEach((v) => this.analyzeExpr(v, scope, fn, true));
        break;
      case 'CallStatement': this.analyzeExpr(s.expression, scope, fn); break;
      case 'FunctionDeclaration': {
        if (s.isLocal) { const b = this.declare(scope, s.identifier.name, s.identifier, { fnNode: s }); s.identifier.binding = b; }
        else if (s.identifier?.type === 'Identifier') {
          const b = scope.lookup(s.identifier.name);
          if (b) s.identifier.binding = b; else this.err(`global functions are not supported (use "local function ${s.identifier.name}")`, s);
        } else this.err('method-style function definitions are not supported', s);
        this.analyzeFn(s, scope, fn);
        break;
      }
      case 'IfStatement': s.clauses.forEach((c) => { if (c.condition) this.analyzeExpr(c.condition, scope, fn); this.analyzeBlock(c.body, new Scope(scope, fn), fn); }); break;
      case 'WhileStatement': this.analyzeExpr(s.condition, scope, fn); this.analyzeBlock(s.body, new Scope(scope, fn), fn); break;
      case 'RepeatStatement': { const inner = new Scope(scope, fn); this.analyzeBlock(s.body, inner, fn); this.analyzeExpr(s.condition, inner, fn); break; }
      case 'DoStatement': this.analyzeBlock(s.body, new Scope(scope, fn), fn); break;
      case 'ForNumericStatement': {
        [s.start, s.end, s.step].forEach((e) => e && this.analyzeExpr(e, scope, fn));
        const inner = new Scope(scope, fn);
        s.variable.binding = this.declare(inner, s.variable.name, s.variable);
        this.analyzeBlock(s.body, inner, fn);
        break;
      }
      case 'ForGenericStatement': {
        s.iterators.forEach((e) => this.analyzeExpr(e, scope, fn));
        const inner = new Scope(scope, fn);
        s.variables.forEach((v) => { v.binding = this.declare(inner, v.name, v); });
        this.analyzeBlock(s.body, inner, fn);
        break;
      }
      case 'ReturnStatement': s.arguments.forEach((e) => this.analyzeExpr(e, scope, fn)); break;
      case 'BreakStatement': break;
      case 'GotoStatement': case 'LabelStatement': this.err('goto/labels are not supported', s); break;
      default: this.err(`unsupported statement ${s.type}`, s);
    }
  }

  analyzeBlock(body, scope, fn) { body.forEach((s) => this.analyzeStmt(s, scope, fn)); }

  analyzeFn(node, scope, parentFn) {
    const fn = this.newFn(node, parentFn);
    const inner = new Scope(scope, fn);
    node.parameters.forEach((p) => {
      if (p.type === 'VarargLiteral') this.err('varargs (...) are not supported', p);
      p.binding = this.declare(inner, p.name, p);
    });
    this.analyzeBlock(node.body, inner, fn);
  }

  analyzeExpr(e, scope, fn, isTarget = false) {
    switch (e.type) {
      case 'Identifier': {
        const b = scope.lookup(e.name);
        if (b) { e.binding = b; if (isTarget) b.reassigned = true; if (!isTarget && fn && b.fnNode) fn.calls.add(b); }
        else if (e.name === 'kit' && this.kit && !isTarget) e.kitNs = true;
        else if (isTarget) this.err(`assignment to undeclared global "${e.name}" (declare it with local)`, e);
        break;
      }
      case 'NumericLiteral': case 'StringLiteral': case 'BooleanLiteral': case 'NilLiteral': break;
      case 'VarargLiteral': this.err('varargs (...) are not supported', e); break;
      case 'BinaryExpression': case 'LogicalExpression': this.analyzeExpr(e.left, scope, fn); this.analyzeExpr(e.right, scope, fn); break;
      case 'UnaryExpression': this.analyzeExpr(e.argument, scope, fn); break;
      case 'MemberExpression':
        this.analyzeExpr(e.base, scope, fn);
        this.checkProp(e);
        if (isTarget && e.base.type === 'Identifier' && e.base.binding?.emptyTable) e.base.binding.dict = true; // t.name = v -> dictionary
        break;
      case 'IndexExpression': this.analyzeExpr(e.base, scope, fn); this.analyzeExpr(e.index, scope, fn); this.noteIndexAssign(e, isTarget); break;
      case 'CallExpression': this.analyzeCall(e, e.base, e.arguments, scope, fn); break;
      case 'StringCallExpression': this.analyzeCall(e, e.base, [e.argument], scope, fn); break;
      case 'TableCallExpression': this.analyzeCall(e, e.base, [e.arguments], scope, fn); break;
      case 'FunctionDeclaration': this.analyzeFn(e, scope, fn); break;
      case 'TableConstructorExpression': {
        const kinds = new Set(e.fields.map((f) => (f.type === 'TableValue' ? 'array' : 'object')));
        if (kinds.size > 1) this.err('tables mixing list items and key=value fields are not supported', e);
        for (const f of e.fields) {
          if (f.type === 'TableKey') this.analyzeExpr(f.key, scope, fn);
          this.analyzeExpr(f.value, scope, fn);
          // remember which callback slot a function literal fills (condition/filter/... must stay synchronous)
          if (f.type === 'TableKeyString' && f.value.type === 'FunctionDeclaration') f.value.slot = f.key.name;
        }
        break;
      }
      default: this.err(`unsupported expression ${e.type}`, e);
    }
  }

  noteIndexAssign(e, isTarget) {
    // t[<non-literal>] = v / t.name = v on a table created with {} means it is a dictionary, not a list
    let base = e.base;
    if (base.type === 'Identifier' && base.binding?.emptyTable && isTarget) {
      const isAppend = e.index.type === 'BinaryExpression' && e.index.operator === '+' && e.index.left.type === 'UnaryExpression' && e.index.left.operator === '#';
      if (!isAppend && e.index.type !== 'NumericLiteral') base.binding.dict = true;
    }
  }

  checkProp(e) {
    if (e.base.type === 'Identifier' && !e.base.binding && !['math', 'table', 'string'].includes(e.base.name)) {
      if (e.base.name === 'kit' && this.kit) {
        if (!this.kit.functions.has(e.identifier.name)) this.err(`unknown shared helper "kit.${e.identifier.name}" (see lua/lib/card-kit.lua)`, e);
        return;
      }
      this.err(`unknown global "${e.base.name}"`, e.base);
    }
    if (e.base.type === 'Identifier' && e.base.binding?.emptyTable && e.base.isTargetMember) e.base.binding.dict = true;
  }

  analyzeCall(call, base, args, scope, fn) {
    // method call: obj:name(args)
    if (base.type === 'MemberExpression' && base.indexer === ':') {
      this.analyzeExpr(base.base, scope, fn);
      const name = base.identifier.name;
      call.methodName = name;
      if (this.api && !this.api.methods.has(name) && !BUILDER_METHODS.has(name)) {
        this.err(`unknown API method ":${name}()" - see docs/SCRIPTING.md for the list of methods`, base);
      }
      if (ASYNC_METHODS.has(name)) { call.isAsyncCall = true; if (fn) fn.direct = true; else this.err(`":${name}()" can only be used inside a function`, call); }
      if (base.base.type === 'Identifier' && base.base.name === 'c' && base.base.binding && BUILDER_METHODS.has(name)) this.noteEffect(call, name, args);
    } else {
      this.analyzeExpr(base, scope, fn);
      if (base.type === 'MemberExpression' && base.base.type === 'Identifier' && !base.base.binding && base.base.name === 'kit' && this.kit && this.kit.async.has(base.identifier.name)) {
        call.isAsyncCall = true;
        if (fn) fn.direct = true; else this.err(`"kit.${base.identifier.name}" can only be used inside a function`, call);
      }
      if (base.type === 'Identifier' && base.binding?.fnNode) { call.targetFn = base.binding; if (fn) fn.calls.add(base.binding); }
      if (base.type === 'Identifier' && !base.binding) {
        if (!GLOBAL_FUNCS.has(base.name)) this.err(`unknown function "${base.name}"`, base);
      }
    }
    args.forEach((a) => this.analyzeExpr(a, scope, fn));
  }

  noteEffect(call, kind, args) {
    const t = args[0];
    const entry = { kind, description: '' };
    if (t && t.type === 'TableConstructorExpression') {
      const d = t.fields.find((f) => f.type === 'TableKeyString' && f.key.name === 'description');
      if (d && d.value.type === 'StringLiteral') entry.description = strValue(d.value);
    }
    this.meta.effects.push(entry);
  }

  solveAsync() {
    for (const f of this.fns) f.isAsync = f.direct;
    let changed = true;
    while (changed) {
      changed = false;
      for (const f of this.fns) {
        if (f.isAsync) continue;
        for (const b of f.calls) if (b.fnNode?.fnInfo?.isAsync) { f.isAsync = true; changed = true; break; }
      }
    }
  }

  checkSyncCallbacks() {
    for (const f of this.fns) {
      const slot = f.node.slot;
      if (f.isAsync && slot && SYNC_KEYS.has(slot)) this.err(`"${slot}" must be synchronous but it (indirectly) asks a player something; do that in cost/target/operation instead`, f.node);
    }
  }

  // =================================================================== codegen
  ind(n) { return '  '.repeat(n); }
  rt(name) { this.usedRt.add(name); return name; }

  isAsyncCall(e) {
    if (e.isAsyncCall) return true;
    return !!(e.targetFn && e.targetFn.fnNode?.fnInfo?.isAsync);
  }

  fnExpr(node, depth, builder = false) {
    const info = node.fnInfo;
    const params = node.parameters.map((p) => p.binding.js).join(', ');
    const savedFn = this.cur;
    this.cur = info;
    info.tempNames = [];
    const body = node.body.map((s) => this.stmt(s, depth + 1, info)).join('\n');
    const temps = info.tempNames.length ? `${this.ind(depth + 1)}let ${info.tempNames.join(', ')};\n` : '';
    this.cur = savedFn;
    return `${info.isAsync ? 'async ' : ''}(${params}) => {\n${temps}${body}${body ? '\n' : ''}${this.ind(depth)}}`;
  }

  temp() {
    const name = `$${this.cur.tempNames.length}`;
    this.cur.tempNames.push(name);
    return name;
  }

  stmt(s, d, fn) {
    const I = this.ind(d);
    switch (s.type) {
      case 'LocalStatement': {
        const names = s.variables.map((v) => v.binding);
        if (s.init.length > names.length) this.err('more values than variables', s);
        const parts = names.map((b, i) => {
          const init = s.init[i];
          if (!init) return `${b.js}`;
          if (init.type === 'TableConstructorExpression' && init.fields.length === 0) return `${b.js} = ${b.dict ? '{}' : '[]'}`;
          return `${b.js} = ${this.value(init, d)}`;
        });
        if (s.init.length === 1 && s.init[0].type === 'CallExpression' && names.length > 1) this.err('multiple return values are not supported', s);
        return `${I}let ${parts.join(', ')};`;
      }
      case 'AssignmentStatement': {
        if (s.variables.length !== s.init.length) this.err('assignment needs the same number of targets and values', s);
        if (s.variables.length === 1) return `${I}${this.assign(s.variables[0], this.value(s.init[0], d), d)};`;
        const dynamic = s.variables.some((v) => v.type === 'IndexExpression' && v.index.type !== 'StringLiteral' && v.index.type !== 'NumericLiteral');
        if (dynamic) this.err('multiple assignment to dynamic indexes is not supported', s);
        const lhs = s.variables.map((v) => this.target(v, d)).join(', ');
        return `${I}[${lhs}] = [${s.init.map((e) => this.value(e, d)).join(', ')}];`;
      }
      case 'CallStatement': return `${I}${this.callExpr(s.expression, d, true)};`;
      case 'FunctionDeclaration': {
        const b = s.identifier.binding;
        return `${I}${s.isLocal ? 'const ' : ''}${b.js} = ${this.fnExpr(s, d)};`;
      }
      case 'IfStatement': {
        let out = '';
        s.clauses.forEach((c, i) => {
          const head = c.type === 'IfClause' ? `if (${this.cond(c.condition, d)})` : c.type === 'ElseifClause' ? `else if (${this.cond(c.condition, d)})` : 'else';
          out += `${i === 0 ? I : ' '}${head} {\n${this.block(c.body, d + 1, fn)}\n${I}}`;
        });
        return out;
      }
      case 'WhileStatement': return `${I}while (${this.cond(s.condition, d)}) {\n${this.block(s.body, d + 1, fn)}\n${I}}`;
      case 'RepeatStatement': return `${I}do {\n${this.block(s.body, d + 1, fn)}\n${I}} while (!(${this.cond(s.condition, d)}));`;
      case 'DoStatement': return `${I}{\n${this.block(s.body, d + 1, fn)}\n${I}}`;
      case 'BreakStatement': return `${I}break;`;
      case 'ReturnStatement':
        if (s.arguments.length > 1) this.err('multiple return values are not supported', s);
        return `${I}return${s.arguments.length ? ' ' + this.value(s.arguments[0], d) : ''};`;
      case 'ForNumericStatement': {
        const v = s.variable.binding.js;
        let step = 1;
        if (s.step) {
          if (s.step.type === 'NumericLiteral') step = s.step.value;
          else if (s.step.type === 'UnaryExpression' && s.step.operator === '-' && s.step.argument.type === 'NumericLiteral') step = -s.step.argument.value;
          else this.err('for-loop step must be a number literal', s.step);
        }
        if (step === 0) this.err('for-loop step cannot be 0', s);
        const end = this.temp();
        return `${I}${end} = ${this.value(s.end, d)};\n${I}for (let ${v} = ${this.value(s.start, d)}; ${v} ${step > 0 ? '<=' : '>='} ${end}; ${v} += ${step}) {\n${this.block(s.body, d + 1, fn)}\n${I}}`;
      }
      case 'ForGenericStatement': return this.forGeneric(s, d, fn);
      default: this.err(`unsupported statement ${s.type}`, s);
    }
    return '';
  }

  block(body, d, fn) { return body.map((s) => this.stmt(s, d, fn)).join('\n'); }

  forGeneric(s, d, fn) {
    const I = this.ind(d);
    const it = s.iterators;
    if (it.length !== 1 || it[0].type !== 'CallExpression' || it[0].base.type !== 'Identifier' || it[0].base.binding || !['ipairs', 'pairs'].includes(it[0].base.name)) {
      this.err('only "for ... in ipairs(t)" and "for ... in pairs(t)" are supported', s);
    }
    const kind = it[0].base.name;
    const src = this.value(it[0].arguments[0], d);
    const [k, v] = s.variables.map((x) => x.binding.js);
    if (s.variables.length > 2) this.err('too many loop variables', s);
    if (kind === 'ipairs') {
      const arr = this.temp();
      const i = `$i${d}`;
      const decl = [k && `const ${k} = ${i} + 1;`, v && `const ${v} = ${arr}[${i}];`].filter(Boolean).join(' ');
      return `${I}${arr} = ${src};\n${I}for (let ${i} = 0; ${i} < ${arr}.length; ${i}++) {\n${this.ind(d + 1)}${decl}\n${this.block(s.body, d + 1, fn)}\n${I}}`;
    }
    return `${I}for (const [${k}, ${v || '$unused'}] of ${this.rt('pairsOf')}(${src})) {\n${this.block(s.body, d + 1, fn)}\n${I}}`;
  }

  // ---- assignment helpers
  target(t, d) {
    if (t.type === 'Identifier') { if (!t.binding) this.err(`assignment to global "${t.name}"`, t); return t.binding.js; }
    if (t.type === 'MemberExpression') return `${this.value(t.base, d)}.${this.prop(t.identifier.name)}`;
    if (t.type === 'IndexExpression') {
      if (t.index.type === 'StringLiteral') return `${this.value(t.base, d)}[${JSON.stringify(t.index.value)}]`;
      if (t.index.type === 'NumericLiteral') return `${this.value(t.base, d)}[${t.index.value - 1}]`;
    }
    this.err('unsupported assignment target', t);
    return '';
  }

  assign(t, rhs, d) {
    if (t.type === 'IndexExpression' && t.index.type !== 'StringLiteral' && t.index.type !== 'NumericLiteral') {
      // t[#t + 1] = v  ->  t.push(v)
      const i = t.index;
      if (i.type === 'BinaryExpression' && i.operator === '+' && i.left.type === 'UnaryExpression' && i.left.operator === '#' && i.right.type === 'NumericLiteral' && i.right.value === 1
        && this.same(i.left.argument, t.base)) return `${this.value(t.base, d)}.push(${rhs})`;
      return `${this.rt('setIdx')}(${this.value(t.base, d)}, ${this.value(t.index, d)}, ${rhs})`;
    }
    return `${this.target(t, d)} = ${rhs}`;
  }

  same(a, b) {
    if (a.type !== b.type) return false;
    if (a.type === 'Identifier') return a.binding === b.binding && a.name === b.name;
    if (a.type === 'MemberExpression') return a.identifier.name === b.identifier.name && this.same(a.base, b.base);
    return false;
  }

  prop(name) { return name; }

  // ---- expressions
  isBool(e) {
    switch (e.type) {
      case 'BooleanLiteral': return true;
      case 'BinaryExpression': return ['==', '~=', '<', '<=', '>', '>='].includes(e.operator);
      case 'UnaryExpression': return e.operator === 'not';
      case 'LogicalExpression': return this.isBool(e.left) && this.isBool(e.right);
      case 'CallExpression': case 'StringCallExpression': case 'TableCallExpression':
        return !!e.methodName && /^(is|can|has|in|typeIncludes|confirm)/.test(e.methodName) || (e.methodName === 'negate' || e.methodName === 'negateAttack');
      default: return false;
    }
  }

  simple(e) { return e.type === 'Identifier' || (e.type === 'MemberExpression' && e.indexer === '.' && this.simple(e.base)); }

  /** JS boolean expression for a Lua condition (applies Lua truthiness only when it is needed) */
  cond(e, d) {
    if (e.type === 'LogicalExpression') {
      const op = e.operator === 'and' ? '&&' : '||';
      return `(${this.cond(e.left, d)} ${op} ${this.cond(e.right, d)})`;
    }
    if (e.type === 'UnaryExpression' && e.operator === 'not') return `!(${this.cond(e.argument, d)})`;
    const js = this.value(e, d);
    if (this.isBool(e)) return js;
    if (e.type === 'NilLiteral') return 'false';
    if (e.type === 'NumericLiteral' || e.type === 'StringLiteral') return 'true';
    if (this.simple(e)) return `(${js} != null && ${js} !== false)`;
    return `${this.rt('T')}(${js})`;
  }

  value(e, d) {
    switch (e.type) {
      case 'NilLiteral': return 'null';
      case 'BooleanLiteral': return String(e.value);
      case 'NumericLiteral': return Number.isFinite(e.value) ? String(e.value) : 'NaN';
      case 'StringLiteral': return JSON.stringify(strValue(e));
      case 'Identifier': {
        if (!e.binding) this.err(`unknown global "${e.name}"`, e);
        return e.binding.js;
      }
      case 'FunctionDeclaration': return this.fnExpr(e, d);
      case 'TableConstructorExpression': return this.table(e, d);
      case 'MemberExpression': return this.member(e, d);
      case 'IndexExpression': {
        const base = this.value(e.base, d);
        if (e.index.type === 'StringLiteral') return `${base}[${JSON.stringify(e.index.value)}]`;
        if (e.index.type === 'NumericLiteral') return `${base}[${e.index.value - 1}]`;
        return `${this.rt('idx')}(${base}, ${this.value(e.index, d)})`;
      }
      case 'CallExpression': case 'StringCallExpression': case 'TableCallExpression': return this.callExpr(e, d, false);
      case 'UnaryExpression': {
        if (e.operator === 'not') return `!(${this.cond(e.argument, d)})`;
        if (e.operator === '#') return `${this.rt('len')}(${this.value(e.argument, d)})`;
        if (e.operator === '-') { const a = this.value(e.argument, d); return e.argument.type === 'NumericLiteral' ? `-${e.argument.value}` : `(-${a})`; }
        this.err(`unsupported unary operator ${e.operator}`, e);
        return '';
      }
      case 'BinaryExpression': return this.binary(e, d);
      case 'LogicalExpression': return this.logical(e, d);
      default: this.err(`unsupported expression ${e.type}`, e);
    }
    return '';
  }

  member(e, d) {
    const b = e.base;
    if (b.type === 'Identifier' && !b.binding) {
      if (b.name === 'kit' && this.kit) {
        const fn = `kit_${e.identifier.name}`;
        this.usedKit.add(fn);
        return fn;
      }
      if (b.name === 'math') {
        const m = { floor: 'Math.floor', ceil: 'Math.ceil', abs: 'Math.abs', max: 'Math.max', min: 'Math.min', sqrt: 'Math.sqrt', huge: 'Infinity', pi: 'Math.PI' }[e.identifier.name];
        if (m) return m;
      }
      this.err(`unknown library member ${b.name}.${e.identifier.name}`, e);
    }
    return `${this.value(b, d)}.${this.prop(e.identifier.name)}`;
  }

  table(e, d) {
    if (!e.fields.length) return '[]';
    if (e.fields[0].type === 'TableValue') return `[${e.fields.map((f) => this.value(f.value, d)).join(', ')}]`;
    const I = this.ind(d + 1);
    const items = e.fields.map((f) => {
      const v = this.value(f.value, d + 1);
      if (f.type === 'TableKeyString') return `${I}${/^[A-Za-z_$][\w$]*$/.test(f.key.name) ? f.key.name : JSON.stringify(f.key.name)}: ${v}`;
      return `${I}[${this.value(f.key, d + 1)}]: ${v}`;
    });
    return `{\n${items.join(',\n')},\n${this.ind(d)}}`;
  }

  binary(e, d) {
    const op = e.operator;
    // constant folding
    if (e.left.type === 'NumericLiteral' && e.right.type === 'NumericLiteral' && ['+', '-', '*', '/'].includes(op)) {
      const v = { '+': e.left.value + e.right.value, '-': e.left.value - e.right.value, '*': e.left.value * e.right.value, '/': e.left.value / e.right.value }[op];
      if (Number.isFinite(v)) return String(v);
    }
    if (op === '..') {
      const parts = [];
      const flat = (n) => { if (n.type === 'BinaryExpression' && n.operator === '..') { flat(n.left); flat(n.right); } else parts.push(n); };
      flat(e);
      const strs = parts.map((p) => this.value(p, d));
      return parts[0].type === 'StringLiteral' ? `(${strs.join(' + ')})` : `("" + ${strs.join(' + ')})`;
    }
    const l = this.value(e.left, d);
    const r = this.value(e.right, d);
    switch (op) {
      case '==': return (e.left.type === 'NilLiteral' || e.right.type === 'NilLiteral') ? `(${l} == ${r})` : `(${l} === ${r})`;
      case '~=': return (e.left.type === 'NilLiteral' || e.right.type === 'NilLiteral') ? `(${l} != ${r})` : `(${l} !== ${r})`;
      case '<': case '<=': case '>': case '>=': case '+': case '-': case '*': case '/': return `(${l} ${op} ${r})`;
      case '%': return `${this.rt('mod')}(${l}, ${r})`;
      case '//': return `Math.floor(${l} / ${r})`;
      case '^': return `Math.pow(${l}, ${r})`;
      default: this.err(`unsupported operator "${op}"`, e); return '';
    }
  }

  logical(e, d) {
    const isAnd = e.operator === 'and';
    const l = this.value(e.left, d);
    const r = this.value(e.right, d);
    if (this.isBool(e.left)) return `(${l} ${isAnd ? '&&' : '||'} ${r})`;
    if (this.simple(e.left)) return isAnd ? `(${this.cond(e.left, d)} ? ${r} : ${l})` : `(${this.cond(e.left, d)} ? ${l} : ${r})`;
    const t = this.temp();
    const truthy = `${this.rt('T')}(${t} = ${l})`;
    return isAnd ? `(${truthy} ? ${r} : ${t})` : `(${truthy} ? ${t} : ${r})`;
  }

  callExpr(e, d, asStatement) {
    const base = e.base;
    const args = e.type === 'CallExpression' ? e.arguments : e.type === 'StringCallExpression' ? [e.argument] : [e.arguments];
    const a = (list = args) => list.map((x) => this.value(x, d)).join(', ');
    let js;

    if (base.type === 'MemberExpression' && base.indexer === ':') {
      js = `${this.value(base.base, d)}.${this.prop(base.identifier.name)}(${a()})`;
    } else if (base.type === 'MemberExpression' && base.base.type === 'Identifier' && !base.base.binding && base.base.name === 'kit' && this.kit) {
      const fn = `kit_${base.identifier.name}`;
      this.usedKit.add(fn);
      js = `${fn}(${a()})`;
    } else if (base.type === 'MemberExpression' && base.base.type === 'Identifier' && !base.base.binding) {
      js = this.libCall(base.base.name, base.identifier.name, args, d, e);
    } else if (base.type === 'Identifier' && !base.binding) {
      js = this.globalCall(base.name, args, d, e);
      if (js === '') return 'undefined';
    } else {
      const baseJs = this.value(base, d);
      // an arrow function literal needs parens to be invoked: (function() ... end)()
      js = base.type === 'FunctionDeclaration' ? `(${baseJs})(${a()})` : `${baseJs}(${a()})`;
    }
    return this.isAsyncCall(e) ? `await ${js}` : js;
  }

  globalCall(name, args, d, node) {
    const a = args.map((x) => this.value(x, d)).join(', ');
    switch (name) {
      case 'tostring': return `${this.rt('tostr')}(${a})`;
      case 'tonumber': return `${this.rt('tonum')}(${a})`;
      case 'type': return `${this.rt('typeOf')}(${a})`;
      case 'error': return `${this.rt('fail')}(${a})`;
      case 'assert': return `${this.rt('assert_')}(${a})`;
      case 'print': return '';
      case 'aconcat': return `${this.rt('aconcat')}(${a})`;
      case 'truthy': return `${this.rt('truthy')}(${a})`;
      case 'ipairs': case 'pairs': this.err(`${name}() is only supported directly inside a for loop`, node); return '';
      default: this.err(`unknown function "${name}"`, node); return '';
    }
  }

  libCall(lib, fn, args, d, node) {
    const v = args.map((x) => this.value(x, d));
    if (lib === 'math') {
      if (fn === 'random') return `${this.rt('rnd')}(${v.join(', ')})`;
      const m = { floor: 'Math.floor', ceil: 'Math.ceil', abs: 'Math.abs', max: 'Math.max', min: 'Math.min', sqrt: 'Math.sqrt' }[fn];
      if (m) return `${m}(${v.join(', ')})`;
    }
    if (lib === 'table') {
      if (fn === 'insert') return v.length === 2 ? `${v[0]}.push(${v[1]})` : `${v[0]}.splice(${v[1]} - 1, 0, ${v[2]})`;
      if (fn === 'remove') return v.length === 1 ? `${v[0]}.pop()` : `${v[0]}.splice(${v[1]} - 1, 1)[0]`;
      if (fn === 'sort') return `${this.rt('tsort')}(${v.join(', ')})`;
      if (fn === 'concat') return `${v[0]}.join(${v[1] ?? '""'})`;
    }
    if (lib === 'string') {
      if (fn === 'format') return `${this.rt('fmt')}(${v.join(', ')})`;
      if (fn === 'upper') return `String(${v[0]}).toUpperCase()`;
      if (fn === 'lower') return `String(${v[0]}).toLowerCase()`;
      if (fn === 'rep') return `String(${v[0]}).repeat(${v[1]})`;
      if (fn === 'find') return `${this.rt('sfind')}(${v.join(', ')})`;
      if (fn === 'sub') return `${this.rt('ssub')}(${v.join(', ')})`;
    }
    this.err(`unsupported library function ${lib}.${fn}`, node);
    return '';
  }
}

const GLOBAL_FUNCS = new Set(['tostring', 'tonumber', 'type', 'error', 'assert', 'print', 'aconcat', 'truthy', 'ipairs', 'pairs']);

/** True value of a Lua string literal from its raw source text.
 *  luaparse's pseudo-latin1 mode decodes \u{XXXX} as UTF-8 bytes mapped to latin1
 *  chars (mojibake) and rejects raw chars above U+00FF, so re-decode from `raw`:
 *  everything except \u{...} decodes identically to luaparse, and \u{...} yields
 *  the real code unit. Literals without \u{...} keep luaparse's value unchanged. */
export function strValue(node) {
  const raw = node.raw;
  if (typeof raw === 'string' && !raw.includes('\\u{')) return node.value;
  const body = raw.slice(1, -1); // strip quotes ('...' or "...")
  let out = '';
  for (let i = 0; i < body.length; i++) {
    const c = body[i];
    if (c !== '\\') { out += c; continue; }
    const n = body[++i];
    switch (n) {
      case 'n': out += '\n'; break;
      case 't': out += '\t'; break;
      case 'r': out += '\r'; break;
      case 'a': out += '\x07'; break;
      case 'b': out += '\b'; break;
      case 'f': out += '\f'; break;
      case 'v': out += '\v'; break;
      case '\\': out += '\\'; break;
      case '"': out += '"'; break;
      case "'": out += "'"; break;
      case 'z': { while (i + 1 < body.length && /\s/.test(body[i + 1])) i++; break; }
      case 'x': { const m = /^[0-9a-fA-F]{1,2}/.exec(body.slice(i + 1)); out += String.fromCharCode(parseInt(m[0], 16)); i += m[0].length; break; }
      case 'u': {
        const m = /^\{([0-9a-fA-F]+)\}/.exec(body.slice(i + 1));
        if (!m) throw new LuaCompileError(`bad \\u{...} escape in string literal`, node, this?.file);
        out += String.fromCodePoint(parseInt(m[1], 16));
        i += m[0].length;
        break;
      }
      default: {
        if (/[0-9]/.test(n)) { const m = /^[0-9]{1,3}/.exec(body.slice(i)); out += String.fromCharCode(parseInt(m[0], 10)); i += m[0].length - 1; }
        else out += n; // \<other> -> the char itself
      }
    }
  }
  return out;
}
