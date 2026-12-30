// GENERATED from 95953557.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95953557, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand",
    limit: {
      count: 1,
      per: "duel",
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
}, { name: "Infernoble Knight Astolfo" });
