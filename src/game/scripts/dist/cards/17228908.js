// GENERATED from 17228908.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17228908, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon 1 \"Jurraegg Token\" (Dinosaur-Type/EARTH/Level 1/ATK 0/DEF 0) to your opponent's field in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "opponent",
          where: "deck",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            pos: "defense",
            attribute: "EARTH",
            names: ["jurraegg token"],
            level: 1,
            atk: 0,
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
}, { name: "Lost World" });
