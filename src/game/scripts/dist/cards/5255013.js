// GENERATED from 5255013.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(5255013, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy this card if a card(s) in your Pendulum Zone is destroyed.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Zefra Path" });
