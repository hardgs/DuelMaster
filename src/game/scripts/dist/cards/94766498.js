// GENERATED from 94766498.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94766498, (c) => {
  c.ignition({
    range: ["hand"],
    description: "you can Special Summon this card (from your hand).",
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
}, { name: "Chronomaly Aztec Mask Golem" });
