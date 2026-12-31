// GENERATED from 8842266.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8842266, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate 1 of these effects; ● Gain 1200 LP.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Inflict 800 damage to your opponent."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damage",
          n: 800,
          who: "opponent",
        });
      }
    },
  });
}, { name: "Poison of the Old Man" });
