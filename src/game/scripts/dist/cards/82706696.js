// GENERATED from 82706696.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82706696, (c) => {
  c.ignition({
    range: ["monster"],
    description: "gain 200 LP.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 200,
        who: "me",
      });
    },
  });
}, { name: "GMX - VELOX" });
