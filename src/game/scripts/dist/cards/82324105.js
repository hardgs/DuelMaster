// GENERATED from 82324105.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82324105, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send 2 cards from your hand to the GY;",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            attribute: "DARK",
            names: ["soul tokens"],
            level: 1,
            atk: 0,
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
}, { name: "Limit Impulse" });
