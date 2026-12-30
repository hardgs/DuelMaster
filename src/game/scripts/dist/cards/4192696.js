// GENERATED from 4192696.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4192696, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand",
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
}, { name: "Eco, Mystical Spirit of the Forest" });
