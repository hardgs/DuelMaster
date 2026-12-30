// GENERATED from 212652.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(212652, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy it",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Trap of the Poisonous Scorpion" });
