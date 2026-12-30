// GENERATED from 43236494.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(43236494, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Beast",
          attribute: "LIGHT",
          level: 7,
          isSynchro: true,
        },
        n: {
          min: 8,
          max: 8,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Fairy Tale Prologue: Journey's Dawn" });
