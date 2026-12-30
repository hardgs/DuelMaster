// GENERATED from 49930315.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49930315, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by discarding 1 WATER monster.",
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
}, { name: "White Stingray" });
