// GENERATED from 25050038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25050038, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Gain 500 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Chain Healing" });
