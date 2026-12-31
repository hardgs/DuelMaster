// GENERATED from 10282757.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10282757, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Apply these effects until the end of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Rank 3 or lower Xyz Monsters gain 500 ATK and DEF.", "Rank 4 or higher Xyz Monsters cannot attack."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 500,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Planckton" });
