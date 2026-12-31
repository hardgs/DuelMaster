// GENERATED from 91842653.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91842653, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If \"Toon World\" on the field is destroyed, destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Toon Summoned Skull" });
