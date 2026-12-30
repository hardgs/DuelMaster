// GENERATED from 15574615.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15574615, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon those targets.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "D.D. Jet Iron" });
