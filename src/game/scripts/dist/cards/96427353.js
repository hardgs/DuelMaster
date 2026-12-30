// GENERATED from 96427353.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96427353, (c) => {
  c.ignition({
    range: ["monster"],
    description: "negate that attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Aqua Armor Ninja" });
