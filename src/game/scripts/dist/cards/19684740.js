// GENERATED from 19684740.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19684740, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can detach 2 Xyz Materials from this card; return all other cards on the field to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            excludeSelf: true,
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
}, { name: "Fairy Knight Ingunar" });
