// GENERATED from 29389368.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29389368, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Gain 4000 LP first.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 4000,
        who: "me",
      });
    },
  });
}, { name: "Nutrient Z" });
