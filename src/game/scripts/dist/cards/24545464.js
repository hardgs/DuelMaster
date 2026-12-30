// GENERATED from 24545464.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24545464, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the attack and destroy 1 monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Synchro Deflector" });
