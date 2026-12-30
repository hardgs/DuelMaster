// GENERATED from 26302522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26302522, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Destroy the monster this card is equipped to",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Blast Sphere" });
