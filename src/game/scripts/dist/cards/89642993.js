// GENERATED from 89642993.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89642993, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card, then activate 1 of these effects; ● At the start of your opponent's next Standby Phase, each player draws 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Each player gains 1000 Life Points."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "heal",
          n: 1000,
          who: "me",
        });
      }
    },
  });
}, { name: "Number 63: Shamoji Soldier" });
