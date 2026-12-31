// GENERATED from 94845226.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94845226, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this face-up card you control is selected as an attack target, you can discard 1 \"Fabled\" monster to negate the attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "The Fabled Rubyruda" });
