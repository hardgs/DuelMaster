// GENERATED from 101403030.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(101403030, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Main Phase (Quick Effect): You can discard any number of \"Sun God\" cards, then choose that number of your opponent's used Main Monster Zones; your opponent must send monsters in those zones to the GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["sun god"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "The Winged Dragon of Ra, Sun God of Darkness" });
