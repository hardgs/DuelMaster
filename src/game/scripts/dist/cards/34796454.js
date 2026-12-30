// GENERATED from 34796454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34796454, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card from your Graveyard.",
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
}, { name: "Triple Star Trion" });
