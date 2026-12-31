// GENERATED from 19162134.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19162134, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "For each player, the first time they do each of the following per turn, they draw 2 cards.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 5 monsters with different Levels at the same time.", "1 monster they control battles 5 times.", "Activate a card or effect as Chain Link 5 or higher.", "Roll 1 six-sided die, or toss a coin, 5 times.", "Take damage that made their LP 500 or less."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
            },
            n: {
              min: 5,
              max: 5,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Dueltaining" });
