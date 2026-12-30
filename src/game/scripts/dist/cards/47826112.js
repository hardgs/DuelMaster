// GENERATED from 47826112.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(47826112, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 3 Level 3 or lower WATER monsters;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 3,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          attribute: "WATER",
          levelMax: 3,
        },
      }) === false)) {
        return false;
      }
      return true;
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
}, { name: "Poseidra, the Atlantean Dragon" });
