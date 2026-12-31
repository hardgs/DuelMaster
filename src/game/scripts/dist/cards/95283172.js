// GENERATED from 95283172.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95283172, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Reveal 1 \"Gold Pride\" monster in your hand; add 1 \"Gold Pride\" monster with a different name from your Deck to your hand, then you can apply the following effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Gold Pride\" monster from your hand, but lose LP equal to its o"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              names: ["gold pride"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Gold Pride - The Crowd Goes Wild!" });
