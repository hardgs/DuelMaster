// GENERATED from 48653261.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48653261, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Select 1 monster on the field. If it is changed to Defense Position this turn, draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Guard Penalty" });
