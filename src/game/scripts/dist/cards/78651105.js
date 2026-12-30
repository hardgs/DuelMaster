// GENERATED from 78651105.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(78651105, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 3 monsters to Tribute Summon (but not Set) this card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 3,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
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
}, { name: "Beast King Barbaros" });
