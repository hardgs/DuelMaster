// GENERATED from 22991179.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22991179, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "negate the attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Insect Neglect" });
