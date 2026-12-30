// GENERATED from 76589815.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op, kit_pay } from '../kit.js';

export default defineCard(76589815, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "your opponent cannot target this card for attacks.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can detach 2 Xyz Materials from this card;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 2,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Battlin' Boxer Cheat Commissioner" });
