// GENERATED from 42155488.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42155488, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Normal Summon this card without Tributing, but its original ATK is halved and its Level becomes 3.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        value: 3,
        dur: "permanent",
      });
    },
  });
}, { name: "Genomix Fighter" });
