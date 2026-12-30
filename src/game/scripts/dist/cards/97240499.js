// GENERATED from 97240499.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97240499, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Orphebull the Harmonious Bullfighter Bard" });
