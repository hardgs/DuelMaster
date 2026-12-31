// GENERATED from 48539234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48539234, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when your opponent draws a card(s) outside of either Draw Phase. After that, each time your opponent draws a card(s) outside of either Draw Phase, immediately draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Appropriate" });
