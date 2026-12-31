// GENERATED from 45037489.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45037489, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Once during each of your turns, when your opponent activates a Spell/Trap Card, you can negate the activation and destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Chevalier de Fleur" });
