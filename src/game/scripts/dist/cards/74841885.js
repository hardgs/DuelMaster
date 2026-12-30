// GENERATED from 74841885.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74841885, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of all Spell Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Sky Scourge Invicil" });
