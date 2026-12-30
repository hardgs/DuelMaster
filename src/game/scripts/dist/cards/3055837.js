// GENERATED from 3055837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3055837, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the Effect Damage you receive and your opponent then selects 1 card from his/her hand and discards it.",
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
}, { name: "Trap of Board Eraser" });
