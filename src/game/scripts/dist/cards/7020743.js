// GENERATED from 7020743.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op, kit_pay } from '../kit.js';

export default defineCard(7020743, (c) => {
  c.continuous({
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle or card effects.",
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can detach 4 materials from this card;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 4,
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
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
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
}, { name: "Tantrum Toddler" });
