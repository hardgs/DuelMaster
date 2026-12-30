// GENERATED from 98927491.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98927491, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon that monster in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Ambulance Rescueroid" });
