// GENERATED from 23212990.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23212990, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Remove 1 Bushido Counter from your side of the field to activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 monster your opponent controls; destroy that target.", "Target 1 card your opponent controls; return that target to the hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "monster",
            who: "opponent",
            filter: {
              kind: "monster",
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "field",
            who: "opponent",
            filter: [],
          },
        });
      }
    },
  });
}, { name: "Six Strike - Thunder Blast" });
