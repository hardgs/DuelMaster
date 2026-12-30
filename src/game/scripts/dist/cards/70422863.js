// GENERATED from 70422863.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70422863, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "negate that attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Hexatellarknight" });
