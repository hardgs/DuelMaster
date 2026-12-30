// GENERATED from 21488686.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21488686, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Gain 1000 Life Points for each face-up Psychic-Type monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Psychic Rejuvenation" });
