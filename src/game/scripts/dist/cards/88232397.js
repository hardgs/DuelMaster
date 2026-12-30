// GENERATED from 88232397.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(88232397, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "This card gains 1500 ATK, and its Level is increased by 1.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 1500,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Skilled Brown Magician" });
