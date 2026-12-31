// GENERATED from 95506252.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95506252, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "If the total Levels of the monsters equipped to this card is greater than 21, destroy this card.",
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
}, { name: "Black Jack the Shadow-Armored Knight" });
