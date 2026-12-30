// GENERATED from 56840427.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56840427, (c) => {
  c.ignition({
    range: ["monster"],
    description: "it gains 500 ATK and 1 monster your opponent controls loses 1000 ATK, until the End Phase.",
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
}, { name: "Number C39: Utopia Ray" });
