// The set of names a card script may use, derived from the runtime classes themselves so the
// compiler can never drift from the real API.
export async function buildApiSpec() {
  const { GameApi, CardHandle } = await import('../../src/game/scripting/api.js');
  const names = (cls) => Object.getOwnPropertyNames(cls.prototype).filter((n) => n !== 'constructor');
  const isGetter = (cls, n) => !!Object.getOwnPropertyDescriptor(cls.prototype, n)?.get;
  const methods = new Set();
  const props = new Set();
  for (const cls of [GameApi, CardHandle]) {
    for (const n of names(cls)) (isGetter(cls, n) ? props : methods).add(n);
  }
  return { methods, props };
}
