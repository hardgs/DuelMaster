// GENERATED from 70095046.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70095046, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute Summon this card by Tributing 1 monster that mentions \"Clear World\".",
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
}, { name: "Clear Vicious Knight" });
