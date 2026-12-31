// GENERATED from 55501446.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55501446, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card is sent from the hand to your Graveyard: You can Special Summon it from the Graveyard.",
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
}, { name: "Lightserpent" });
