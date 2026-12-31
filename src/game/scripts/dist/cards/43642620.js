// GENERATED from 43642620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43642620, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Destroy this card if you do not have a Zombie-Type monster in your Graveyard.",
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
}, { name: "Zombie Mammoth" });
