// GENERATED from 52155219.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52155219, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Salamangreat\" monster from your Deck to your hand.", "Target 1 \"Salamangreat\" Link Monster you control that was Link Summoned using a "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["salamangreat"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Salamangreat Circle" });
