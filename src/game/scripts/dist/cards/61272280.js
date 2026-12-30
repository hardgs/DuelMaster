// GENERATED from 61272280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61272280, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy that opponent's monster.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Vahram, the Magistus Divinity Dragon" });
