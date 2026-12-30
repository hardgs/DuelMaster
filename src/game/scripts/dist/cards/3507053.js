// GENERATED from 3507053.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3507053, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate that attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Appliancer Dryer Drake" });
