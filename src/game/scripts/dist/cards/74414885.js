// GENERATED from 74414885.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74414885, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon any number of monsters with different names from your hand and/or GY, in Defense Position, that are all \"Neo-Spacian\" monsters or \"Elemental HERO Neos\", but negate their effects, and as long as you control any of those Special Summoned monsters face-up, you cannot Special Summon monst",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "NEXT" });
