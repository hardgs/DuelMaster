// GENERATED from 19932396.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19932396, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "First Step Towards Infestation" });
