// GENERATED from 48596760.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48596760, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase: Inflict 500 damage to your opponent.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Luna the Dark Spirit" });
