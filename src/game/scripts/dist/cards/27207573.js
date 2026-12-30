// GENERATED from 27207573.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27207573, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "it gains 800 ATK until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 800,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Infestation Tool" });
