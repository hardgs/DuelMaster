// GENERATED from 9201964.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9201964, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "end the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "D - Fortune" });
