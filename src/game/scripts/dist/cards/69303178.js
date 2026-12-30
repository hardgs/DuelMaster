// GENERATED from 69303178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69303178, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Send it to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Majestic Mech - Ohka" });
