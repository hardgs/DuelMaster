// GENERATED from 86049351.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86049351, (c) => {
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
}, { name: "Last Counter" });
