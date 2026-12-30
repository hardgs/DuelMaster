// GENERATED from 59708927.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59708927, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card and 1 Level 4 or lower Fiend-Type monster from your hand.",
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
}, { name: "Umbral Horror Ghost" });
