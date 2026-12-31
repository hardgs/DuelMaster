// GENERATED from 87497553.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87497553, (c) => {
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
      let opt = await g.selectOption(g.player, ["Your opponent cannot activate cards or effects in response to the activation of ", "After damage calculation, if your \"Crusadia\" Link Monster destroys an opponent's"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Crusadia Testament" });
