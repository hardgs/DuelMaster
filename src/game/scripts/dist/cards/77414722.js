// GENERATED from 77414722.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(77414722, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Discard 1 card: negate the activation of a Spell Card and destroy it.",
    condition: (g) => {
      let l = g.chainLink;
      return ((((l != null) && (l.player !== g.player)) && l.card.isSpell()) && (len(g.hand(g.player)) > 0));
    },
    cost: async (g) => {
      let d = await g.selectCards({
        from: g.hand(g.player),
        title: "Discard 1 card",
      });
      if ((len(d) === 0)) {
        return false;
      }
      g.discard(d, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Magic Jammer" });
