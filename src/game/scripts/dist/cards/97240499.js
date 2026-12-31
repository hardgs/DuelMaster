// GENERATED from 97240499.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97240499, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle, after damage calculation: You can banish that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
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
}, { name: "Orphebull the Harmonious Bullfighter Bard" });
