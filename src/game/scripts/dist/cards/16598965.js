// GENERATED from 16598965.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16598965, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can draw 3 cards",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 3,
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
            min: 2,
            max: 2,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Stained Glass of Light & Dark" });
