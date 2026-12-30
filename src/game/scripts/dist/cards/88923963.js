// GENERATED from 88923963.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88923963, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Noble Knight Token\" (Warrior/LIGHT/Level 4/ATK 1000/DEF 1000), also you cannot Special Summon monsters for the rest of this turn, except \"Noble Knight\" monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            attribute: "LIGHT",
            names: ["noble knight token"],
            exclude: "noble knight",
            level: 4,
            atk: 1000,
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Noble Knight Iyvanne" });
