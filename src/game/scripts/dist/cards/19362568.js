// GENERATED from 19362568.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19362568, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 \"Windwitch\" monster in your GY; Special Summon it in Defense Position.", "When your opponent activates a card or effect in response to your \"Windwitch\" mo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "defense",
        });
      }
    },
  });
}, { name: "Icy Breeze Refrain" });
