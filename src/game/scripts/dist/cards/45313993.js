// GENERATED from 45313993.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45313993, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand, but its ATK becomes halved.",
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
}, { name: "Red Warg" });
