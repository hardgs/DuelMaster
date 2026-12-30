// GENERATED from 38528901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38528901, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy it, and add 1 \"Ice Barrier\" monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Shock Troops of the Ice Barrier" });
