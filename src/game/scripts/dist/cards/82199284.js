// GENERATED from 82199284.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82199284, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot declare an attack unless you return 1 card you control to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Mist Valley Falcon" });
