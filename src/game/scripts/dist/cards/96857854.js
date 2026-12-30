// GENERATED from 96857854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(96857854, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card in Defense Position as a Normal Monster (Fiend-Type/DARK/Level 1/ATK 0/DEF 1000) to your opponent's field.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "event",
          event: "destroyed",
        }, {
          t: "selfLocation",
          where: "grave",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Diamond Duston" });
