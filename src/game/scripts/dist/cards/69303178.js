// GENERATED from 69303178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69303178, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can Normal Summon this card without Tributing. If you do, during the End Phase: Send it to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Majestic Mech - Ohka" });
