// GENERATED from 27503418.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27503418, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the attack",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "King's Synchro" });
