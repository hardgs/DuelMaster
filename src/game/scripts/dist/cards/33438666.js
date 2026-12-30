// GENERATED from 33438666.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33438666, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon them from the GYs to your field.",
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
}, { name: "Vampire Grimson" });
