// GENERATED from 89743495.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(89743495, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 Cyberse monster you control in the Extra Monster Zone;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Cyberse",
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
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            race: "Cyberse",
            level: 4,
          },
          n: {
            min: 0,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Mathmech Division" });
