// GENERATED from 42868711.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42868711, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effect of Spell and Trap Cards controlled by your opponent that target this face-up card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Gora Turtle of Illusion" });
