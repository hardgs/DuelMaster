// GENERATED from 1073952.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(1073952, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 1 face-up Continuous Trap you control to the GY; draw 2 cards.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          kind: "trap",
          isContinuous: true,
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
}, { name: "Magic Planter" });
