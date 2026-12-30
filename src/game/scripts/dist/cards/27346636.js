// GENERATED from 27346636.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(27346636, (c) => {
  c.quick({
    description: "When a Spell/Trap Card is activated: discard 1 card; negate the activation and destroy it.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && (T($0 = g.chainLink.card.isSpell()) ? $0 : g.chainLink.card.isTrap()))) ? (len(g.hand(g.player)) > 0) : $1);
    },
    cost: async (g) => {
      let hs = await g.selectCards({
        from: g.hand(g.player),
        min: 1,
        max: 1,
        title: "Discard 1 card",
      });
      if (!(T(truthy(len(hs))))) {
        return false;
      }
      g.discard(hs[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Gladiator Beast Heraklinos" });
