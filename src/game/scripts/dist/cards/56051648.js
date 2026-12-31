// GENERATED from 56051648.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56051648, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When your opponent declares a direct attack, while you have 3 or more Insect monsters in your GY: Negate the attack, and if you do, Special Summon 3 \"Spider Tokens\" (Insect/EARTH/Level 1/ATK 100/DEF 100) in Attack Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "token",
        count: 3,
        name: "Spider Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Spider Egg" });
