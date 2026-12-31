// GENERATED from 86778566.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86778566, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the Battle Phase, activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 monster on the field; it cannot be destroyed by battle or by card effec", "You take no battle damage during this Battle Phase."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_battle",
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_effect",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Impenetrable Attack" });
