// GENERATED from 4064256.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4064256, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "All monsters on the field and in the GYs become Zombie monsters. Neither player can Tribute Summon monsters, except Zombie monsters.",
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
}, { name: "Zombie World" });
