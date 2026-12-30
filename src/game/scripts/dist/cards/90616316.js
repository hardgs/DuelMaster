// GENERATED from 90616316.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90616316, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon it in face-down Defense Position.",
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
}, { name: "The Fabled Peggulsus" });
