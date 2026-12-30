// GENERATED from 36668118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(36668118, (c) => {
  c.continuous({
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "any",
            names: ["rokket"],
          },
        },
      });
    },
    description: "All \"Rokket\" monsters on the field gain 300 ATK/DEF.",
  });
  c.activate({
    range: ["hand"],
    description: "Special Summon up to 2 \"Rokket\" monsters with different names from your hand in Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            pos: "defense",
            names: ["rokket"],
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Boot Sector Launch" });
