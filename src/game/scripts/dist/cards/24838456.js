// GENERATED from 24838456.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24838456, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation and effects of all other cards in the same Chain, and destroy them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Vanity's Call" });
