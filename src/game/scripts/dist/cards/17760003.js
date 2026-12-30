// GENERATED from 17760003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17760003, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy it and draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Genex Ally Triarm" });
