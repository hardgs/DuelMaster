// GENERATED from 57662975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57662975, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy all Spell and Trap Cards on the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "both",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Darkstorm Dragon" });
