// GENERATED from 50091196.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(50091196, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    description: "When this card is Synchro Summoned: You can draw 1 card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Once per Chain, during your opponent's Main Phase, you can (Quick Effect): Immediately after this effect resolves, Synchro Summon using this card you control.",
    condition: (g) => {
      return (!((g.isMyTurn != null && g.isMyTurn !== false)) && g.isMainPhase);
    },
    operation: (g) => {
    },
  });
}, { name: "Formula Synchron" });
