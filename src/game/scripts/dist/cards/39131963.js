// GENERATED from 39131963.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39131963, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy any monster that inflicts Battle Damage to a player's Life Points by attacking directly.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Des Counterblow" });
