// GENERATED from 93946239.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93946239, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 1 card, and if you do, during the End Phase of this turn",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Into the Void" });
