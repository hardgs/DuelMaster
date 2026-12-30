// GENERATED from 45037489.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45037489, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can negate the activation and destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Chevalier de Fleur" });
