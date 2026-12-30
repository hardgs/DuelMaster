// GENERATED from 57477163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57477163, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, and if you do, it gains 800 ATK.",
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
}, { name: "Frightfur Sheep" });
