// GENERATED from 58131925.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58131925, (c) => {
  c.quick({
    range: ["monster"],
    description: "it gains 500 ATK until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 500,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Blackwing - Damascus the Polar Night" });
