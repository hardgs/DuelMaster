// GENERATED from 89693655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89693655, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "also destroy the monster with the lower ATK and inflict 500 damage to the player that revealed it.",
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
}, { name: "Subspace Battle" });
