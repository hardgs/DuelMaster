// GENERATED from 67378935.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67378935, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 face-up monster you control that has a Level; Special Summon 1 monster ", "Target 1 Xyz Monster you control; add 1 card attached to it to the hand."], "Choose an effect");
      if ((opt === 1)) {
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
              max: 1,
            },
          },
          pos: "defense",
        });
      }
    },
  });
}, { name: "Overlay Network" });
