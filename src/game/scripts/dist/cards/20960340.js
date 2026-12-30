// GENERATED from 20960340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(20960340, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card in Attack Position as an Effect Monster (Warrior-Type/LIGHT/Level 4/ATK ?/DEF 0) that has ATK equal to your LP",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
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
}, { name: "Krystal Avatar" });
