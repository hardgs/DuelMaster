// GENERATED from 37812118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37812118, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Toss a coin: ● Heads: Draw 2 cards.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Tails: Your opponent draws 2 cards."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "opponent",
        });
      }
    },
  });
}, { name: "Cup of Ace" });
