// GENERATED from 96004535.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96004535, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Unbreakable Xyz Barrier" });
