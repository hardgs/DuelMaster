// GENERATED from 77972406.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77972406, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the attack and end the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Ambush Fangs" });
