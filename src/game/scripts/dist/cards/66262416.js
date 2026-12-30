// GENERATED from 66262416.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66262416, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, and if you do, your monster cannot be destroyed by that battle, also you take no battle damage from that battle.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Destiny HERO - Dreamer" });
