// GENERATED from 25801745.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25801745, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Lo, the Prayers of the Voiceless Voice" });
