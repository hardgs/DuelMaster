// GENERATED from 81192859.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81192859, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can destroy that opponent's monster.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Gagaku-P.U.N.K. Wild Picking" });
