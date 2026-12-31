// GENERATED from 49217579.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49217579, (c) => {
  c.ignition({
    range: ["grave"],
    description: "During the End Phase of a turn this card attacked or was attacked: Banish this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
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
}, { name: "Mirage Knight" });
