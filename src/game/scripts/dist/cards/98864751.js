// GENERATED from 98864751.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98864751, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "it can make a second attack during this Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
}, { name: "Air Cracking Storm" });
