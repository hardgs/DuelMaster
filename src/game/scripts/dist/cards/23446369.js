// GENERATED from 23446369.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23446369, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control an Illusion or Spellcaster monster: Activate 1 of these effects; ● Your Illusion and Spellcaster monsters cannot be destroyed by battle this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["During your opponent's turn: Target 1 face-up monster your opponent controls; ta", "When an opponent's monster declares an attack: Target 1 face-up monster your opp"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Eye of Illusion" });
