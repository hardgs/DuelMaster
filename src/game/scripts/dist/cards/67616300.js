// GENERATED from 67616300.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67616300, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Main Phase: The turn player can pay 1000 LP, then activate 1 of these effects; ● Draw 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy this card.", "Your opponent gains 1000 LP. Neither player can activate cards or effects in res"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "lock",
          who: "both",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Chicken Game" });
