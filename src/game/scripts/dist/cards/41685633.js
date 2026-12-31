// GENERATED from 41685633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41685633, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "When a Thunder monster's effect is activated in the hand, even during the Damage Step (Quick Effect): You can destroy 1 card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card would be destroyed by card effect, you can banish 2 cards from your GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: [],
          n: {
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Thunder Dragon Titan" });
