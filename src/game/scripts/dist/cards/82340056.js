// GENERATED from 82340056.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82340056, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the attack, and if you do, Special Summon 2 \"Ceremonial Tokens\" (Rock-Type/EARTH/Level 1/ATK 0/DEF 0), and if you do that",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["earthbound immortal"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Offering to the Immortals" });
