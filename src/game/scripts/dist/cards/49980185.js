// GENERATED from 49980185.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49980185, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only during the End Phase. Gain 1000 Life Points for each Psychic-Type monster sent to the Graveyard this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Supernatural Regeneration" });
