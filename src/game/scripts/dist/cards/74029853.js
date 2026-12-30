// GENERATED from 74029853.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(74029853, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 2 cards.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "spelltrap",
          who: "both",
          kind: "spell",
          names: ["bamboo sword"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Golden Bamboo Sword" });
