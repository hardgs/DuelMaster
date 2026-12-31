// GENERATED from 82105704.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82105704, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Choose 1 card on the field, and until the end of the next turn, the first time it would be destroyed by card effect, it is not destroyed. After choosing a card, then you can apply the following effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from y", "This card can attack monsters a number of times each Battle Phase, up to the num"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["purrely"],
              kind: "monster",
              level: 1,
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
}, { name: "Purrely Happy Memory" });
