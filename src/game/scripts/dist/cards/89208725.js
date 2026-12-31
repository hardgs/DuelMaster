// GENERATED from 89208725.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89208725, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Take 1 Field Spell from your Deck, and either activate it or add it to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Metaverse" });
