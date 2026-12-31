// GENERATED from 50470982.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50470982, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Both players toss a coin once. If a player's result is Heads, they gain 2000 Life Points, and if their result is Tails, they take 2000 damage.",
    operation: async (g) => {
      if ((g.random(2) === 0)) {

      } else {
        await kit_op(g, {
          op: "damage",
          who: "me",
          n: 2000,
        });
      }
    },
  });
}, { name: "The Paths of Destiny" });
