// GENERATED from 42562690.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42562690, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, negate that attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Performapal Skeeter Skimmer" });
