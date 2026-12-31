// GENERATED from 53519297.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53519297, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish 2 face-up \"Blackwing\" Tuner monsters you control; draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Blackboost" });
