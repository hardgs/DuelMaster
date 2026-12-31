// GENERATED from 57285770.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57285770, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Send 1 \"Therion\" card, except \"Therion Charge\", or 1 \"Endless Engine Argyro System\" from your hand or your face-up Spell & Trap Zone to the GY; draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Therion Charge" });
