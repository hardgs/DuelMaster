// GENERATED from 4103668.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4103668, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy 1 Spell/Trap your opponent controls.",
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
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "opponent",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Tengu, the Winged Mayakashi" });
