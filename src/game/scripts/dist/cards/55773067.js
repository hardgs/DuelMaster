// GENERATED from 55773067.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55773067, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent discards 1 card they just drew.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "Drop Off" });
