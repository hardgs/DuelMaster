// GENERATED from 90965652.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90965652, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Add 1 \"Catalyst Field\" from your Deck to your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Burnout\", and 1 \"Chemicritter\" monster, from your Deck to your hand. You "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["burnout", "chemicritter"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Dimer Synthesis" });
