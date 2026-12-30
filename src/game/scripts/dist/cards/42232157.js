// GENERATED from 42232157.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42232157, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon up to 5 Normal Monsters from your hand and/or GY in Attack Position, also you cannot Special Summon from the Extra Deck for the rest of this turn after this card resolves.",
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
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            pos: "attack",
            isNormal: true,
          },
          n: {
            min: 0,
            max: 5,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Stage of Destiny" });
