// GENERATED from 58851034.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(58851034, (c) => {
  c.activate({
    speed: 3,
    description: "When a Spell Card is activated: Discard 1 Spell; negate the activation, and if you do, destroy it, and if you do that, your opponent cannot activate Spell Cards with that name for the rest of this Duel.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isSpell());
    },
    cost: async (g) => {
      let pool = g.hand(g.player).filter((h) => {
        return h.isSpell();
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Discard 1 card",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.discard(ts[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Cursed Seal of the Forbidden Spell" });
