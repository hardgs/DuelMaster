// GENERATED from 24521325.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24521325, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card (from your hand) to your zone a Cyberse Link Monster points to.",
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
}, { name: "Template Skipper" });
