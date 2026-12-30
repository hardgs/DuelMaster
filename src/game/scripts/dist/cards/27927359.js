// GENERATED from 27927359.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27927359, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of Flip monsters this card destroys by battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Harpie Lady 2" });
