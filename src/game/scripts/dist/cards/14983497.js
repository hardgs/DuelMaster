// GENERATED from 14983497.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14983497, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is sent directly from the hand to the Graveyard, you can Special Summon it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Mist Valley Baby Roc" });
