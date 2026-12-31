// GENERATED from 91949988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91949988, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can also Xyz Summon this card by using a Rank 5 or 6 Xyz Monster you control as material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "xyz",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            kind: "monster",
            isXyz: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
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
  c.continuous({
    range: ["monster"],
    description: "(Transfer its materials to this card.) If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props: ["piercing"],
  });
}, { name: "Gaia Dragon, the Thunder Charger" });
