// GENERATED from 22493811.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22493811, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 2 \"Army Ant Tokens\" (Insect-Type/EARTH/Level 4/ATK 500/DEF 1200) on your side of the field.",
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
            attribute: "EARTH",
            names: ["army ant tokens"],
            level: 4,
            atk: 500,
            isToken: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Multiplication of Ants" });
