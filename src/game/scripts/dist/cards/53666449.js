// GENERATED from 53666449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53666449, (c) => {
  c.ignition({
    range: ["grave"],
    description: "Each time a Counter Trap Card is activated, immediately after it resolves, this card gains 500 ATK, and if it does, and \"The Sanctuary in the Sky\" is on the field, add 1 Counter Trap with a different name from your GY to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "trap",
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
}, { name: "Minerva, Scholar of the Sky" });
