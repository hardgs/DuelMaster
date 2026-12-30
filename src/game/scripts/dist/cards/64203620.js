// GENERATED from 64203620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64203620, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Take 3000 damage.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 3000,
        who: "me",
      });
    },
  });
}, { name: "Jormungardr the Nordic Serpent" });
