// GENERATED from 45313724.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45313724, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "This card is sent to the GY if you have any cards in your hand. If an \"Infernity\" monster(s) and/or a Level 8 DARK Dragon Synchro Monster(s) you control would be destroyed by your opponent's card effect, you can banish 1 \"Infernity\" card from your GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["infernity"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Void Cauldron" });
