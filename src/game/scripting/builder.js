// Turns a script's build(c) function into normalised effect templates.
const RANGES = ['deck', 'hand', 'monster', 'spell', 'field', 'set', 'grave', 'banished', 'extra'];

export const DEFAULT_RANGE = {
  activate: ['hand', 'set'],
  ignition: ['monster'],
  quick: ['monster'],
  trigger: ['monster', 'spell', 'field'],
  continuous: ['monster', 'spell', 'field'],
};

export function compile(def) {
  if (def.compiled) return def.compiled;
  const effects = [];
  const add = (kind, spec = {}) => {
    const range = spec.range === 'any' ? RANGES : spec.range || DEFAULT_RANGE[kind];
    for (const r of range) if (!RANGES.includes(r)) throw new Error(`card ${def.id}: unknown range "${r}"`);
    const index = effects.length;
    effects.push({
      kind,
      cardId: def.id,
      index,
      id: spec.id || `e${index}`,
      description: spec.description || '',
      range,
      event: spec.event || null,
      // 1 = normal, 2 = quick / trap, 3 = counter
      speed: spec.speed ?? (kind === 'quick' ? 2 : 1),
      mandatory: !!spec.mandatory,
      condition: spec.condition || null,
      cost: spec.cost || null,
      target: spec.target || null,
      operation: spec.operation || null,
      // limit: { count: 1, per: 'turn' | 'duel', scope: 'name' | 'card', group? }   (default scope: name = "hard" limit;
      // a group makes several effects share one counter, e.g. "You can only use 1 of these effects per turn")
      limit: spec.limit ? { count: 1, per: 'turn', scope: 'name', ...spec.limit } : null,
      stat: spec.stat || null,
      props: spec.props || null,
      appliesTo: spec.appliesTo || null,
      // Normal Spells/Traps normally go to the Graveyard after resolving; stays = true keeps the card on the field (e.g. Swords of Revealing Light)
      stays: !!spec.stays,
      phase: spec.phase || null,
      during: spec.during || null,
    });
    return effects[index];
  };

  const c = {
    /** Spell/Trap activation (or "when this card is activated" effects). Quick-Play Spells and Traps are speed 2. */
    activate: (spec) => add('activate', { speed: 1, ...spec }),
    /** Monster/field/grave effect that you may use during your Main Phase (speed 1). */
    ignition: (spec) => add('ignition', spec),
    /** Effect usable at any time you have priority incl. the opponent's turn (speed 2). */
    quick: (spec) => add('quick', { speed: 2, ...spec }),
    /** Effect that triggers on a game event (spec.event). Optional unless mandatory: true. */
    trigger: (spec) => {
      if (!spec || !spec.event) throw new Error(`card ${def.id}: trigger needs an event`);
      return add('trigger', spec);
    },
    /** Always-on effect: spec.stat = {atk,def}, spec.props = ['cannot_attack', ...], spec.appliesTo(g, card) */
    continuous: (spec) => add('continuous', spec),
  };
  def.build(c);
  def.compiled = effects;
  return effects;
}
