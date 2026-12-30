// GENERATED from 34761062.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34761062, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Heavy Knight of the Flame" });
