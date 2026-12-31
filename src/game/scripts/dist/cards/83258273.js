// GENERATED from 83258273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83258273, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If your monster inflicts battle damage to your opponent: Send the top card of their Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Robbin' Zombie" });
