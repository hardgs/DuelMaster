// GENERATED from 29590905.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29590905, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "After that battle, end the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Super Junior Confrontation" });
