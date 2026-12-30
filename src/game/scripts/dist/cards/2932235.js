// GENERATED from 2932235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2932235, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card, also you take no effect damage from your card effects this turn.",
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
}, { name: "Thousand Umbral Horror" });
