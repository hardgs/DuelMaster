// GENERATED from 5284653.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5284653, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of that monster (including in the Graveyard).",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Evilswarm Obliviwisp" });
