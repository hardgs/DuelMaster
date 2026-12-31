// GENERATED from 86852702.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86852702, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard 1 card; add 2 \"Machina\" monsters with different names from each other fr", "Discard 1 \"Machina\" card; add 2 \"Machina\" cards with different names from each o"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["machina"],
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: {
            names: ["machina"],
          },
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["machina"],
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Machina Redeployment" });
