// GENERATED from 19932396.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(19932396, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Return 1 face-up Tribute Summoned \"Steelswarm\" monster you control to the hand; draw 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["steelswarm"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "First Step Towards Infestation" });
