// GENERATED from 59344077.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(59344077, (c) => {
  c.activate({
    speed: 3,
    description: "When your opponent activates a Spell Card: They can discard 1 Spell Card to negate this card's effect, otherwise negate the activation of their Spell Card, and if you do, destroy it.",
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
}, { name: "Magic Drain" });
