// GENERATED from 54239282.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54239282, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Look at 1 random card in your opponent's hand, then apply 1 of the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard both that opponent's card and 1 card from your hand of the same type (Mo", "Lose 1000 LP."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "Old Mind" });
