// GENERATED from 83274244.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83274244, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Normal Summon this card without Tributing, but its original ATK becomes 1800.",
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
        value: 1800,
      });
    },
  });
}, { name: "Dododo Warrior" });
