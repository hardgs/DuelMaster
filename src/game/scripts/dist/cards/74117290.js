// GENERATED from 74117290.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74117290, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each player draws 1 card, then each player discards 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "both",
      });
    },
  });
}, { name: "Dark World Dealings" });
