// GENERATED from 79759367.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79759367, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Negate the activation, then if you control \"Madolche Puddingcess\"",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Madolche Nights" });
