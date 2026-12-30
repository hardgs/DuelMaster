// GENERATED from 63465535.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63465535, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can destroy the monster equipped to this card by its effect instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Underground Arachnid" });
