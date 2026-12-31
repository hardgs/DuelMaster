// GENERATED from 80161395.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80161395, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Tribute 1 monster. Select either its ATK or DEF and gain that many Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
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
}, { name: "Mystik Wok" });
