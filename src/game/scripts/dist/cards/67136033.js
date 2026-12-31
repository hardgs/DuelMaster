// GENERATED from 67136033.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67136033, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Normal Summon this card without Tributing, but its original ATK becomes 1300.",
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
        value: 1300,
      });
    },
  });
}, { name: "Coach Captain Bearman" });
