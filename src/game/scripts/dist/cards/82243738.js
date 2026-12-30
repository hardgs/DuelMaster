// GENERATED from 82243738.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82243738, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by revealing 1 Level 7 or higher monster from your hand.",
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
}, { name: "Angel O1" });
