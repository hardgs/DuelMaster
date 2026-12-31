// GENERATED from 18756904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(18756904, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 1 face-up non-Effect Monster you control to the GY; draw 2 cards.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          kind: "monster",
          isEffect: true,
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "White Elephant's Gift" });
