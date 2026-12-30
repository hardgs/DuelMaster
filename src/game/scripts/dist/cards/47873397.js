// GENERATED from 47873397.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47873397, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can negate that attack",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Totem Pole" });
