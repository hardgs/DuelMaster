// GENERATED from 42956963.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(42956963, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 monster; Special Summon 3 \"Nightmare Archfiend Tokens\" (Fiend-Type/DARK/Level 6/ATK 2000/DEF 2000) to your opponent's field in Attack Position. Each time 1 is destroyed, its controller takes 800 damage.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Nightmare Archfiend Tokens",
        atk: 0,
        def: 0,
        level: 6,
        attribute: "DARK",
      });
    },
  });
}, { name: "Nightmare Archfiends" });
