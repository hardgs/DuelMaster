// GENERATED from 58143766.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58143766, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Take 1 \"Volcanic\" monster from your Deck, and either add it to your hand or Special Summon it, ignoring its Summoning conditions, but return it to the hand during the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            names: ["volcanic"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Volcanic Emission" });
