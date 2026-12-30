// GENERATED from 91749600.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(91749600, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "hand",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Generaider\" monster from your hand or GY, except \"Vala, Seidhr of the Generaider Bosses\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
            names: ["generaider"],
            exclude: "vala, seidhr of the generaider bosses",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Vala, Seidhr of the Generaider Bosses" });
