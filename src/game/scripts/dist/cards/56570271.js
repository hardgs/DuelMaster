// GENERATED from 56570271.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56570271, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can draw 2 cards.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Destiny HERO - Disk Commander" });
