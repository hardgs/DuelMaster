// GENERATED from 85682655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85682655, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Wind-Up Juggler" });
