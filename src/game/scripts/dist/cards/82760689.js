// GENERATED from 82760689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82760689, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "During the End Phase, if you Summoned 2 or more \"Cloudian\" monsters with the same name this turn, draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Lucky Cloud" });
