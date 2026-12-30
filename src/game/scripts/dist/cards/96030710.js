// GENERATED from 96030710.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96030710, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card, also you cannot Special Summon \"Centur-Ion Atrii\" for the rest of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card.",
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
}, { name: "Centur-Ion Atrii" });
