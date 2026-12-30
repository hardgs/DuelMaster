// GENERATED from 88477149.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88477149, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 2 \"Ice Pillar Tokens\" (Aqua/WATER/Level 4/ATK 1900/DEF 1200) in Defense Position, also you cannot Special Summon from the Extra Deck for the rest of this turn after this card resolves.",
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
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            pos: "defense",
            attribute: "WATER",
            names: ["ice pillar tokens"],
            level: 4,
            atk: 1900,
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
}, { name: "Twin Pillars of Ice" });
