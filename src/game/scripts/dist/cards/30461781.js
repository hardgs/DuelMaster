// GENERATED from 30461781.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30461781, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate 1 of these effects: ● Draw 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Activate only if your opponent controls a face-up Spirit monster. Draw 2 cards."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
    },
  });
}, { name: "Legacy of Yata-Garasu" });
