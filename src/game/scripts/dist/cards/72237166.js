// GENERATED from 72237166.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72237166, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When you Tribute Summon a monster by Tributing this card, return this card to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Samsara Kaiser" });
