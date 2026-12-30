// GENERATED from 82052602.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82052602, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon from your Graveyard as many monsters as possible that were destroyed by battle this turn, in face-up Defense Position",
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
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            faceUp: true,
            pos: "defense",
          },
          n: {
            min: 1,
            max: 99,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "me",
      });
    },
  });
}, { name: "Gagagaback" });
