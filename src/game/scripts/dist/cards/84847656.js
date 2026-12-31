// GENERATED from 84847656.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84847656, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a Psychic-Type monster(s) on the field would be destroyed, you can pay 500 LP and destroy this card instead.",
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
}, { name: "Telekinetic Shocker" });
