// GENERATED from 76891401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76891401, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When a face-up Level 3 or lower monster on the field is sent to the Graveyard, this card's ATK becomes 3000 until the End Phase of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 3000,
      });
    },
  });
}, { name: "Sea Dragon Lord Gishilnodon" });
