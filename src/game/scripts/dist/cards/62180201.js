// GENERATED from 62180201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62180201, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot be Special Summoned. This card cannot be Normal Summoned or Set except by Tributing 3 monsters. Halve the ATK and DEF of all monsters on the field, except this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        factor: 0.5,
        dur: "permanent",
      });
    },
  });
}, { name: "The Wicked Dreadroot" });
