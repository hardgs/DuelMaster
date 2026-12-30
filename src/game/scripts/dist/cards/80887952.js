// GENERATED from 80887952.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80887952, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card by Tributing 1 \"Helios - The Primordial Sun\".",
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
}, { name: "Helios Duo Megistus" });
