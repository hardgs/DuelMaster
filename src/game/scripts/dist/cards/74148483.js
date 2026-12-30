// GENERATED from 74148483.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74148483, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by sending 1 other \"Infernity\" monster in your hand to the GY.",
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
}, { name: "Infernity Wildcat" });
