// GENERATED from 19671433.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19671433, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 2 cards",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Mannadium Imaginings" });
