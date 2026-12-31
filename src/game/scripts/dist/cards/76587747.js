// GENERATED from 76587747.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76587747, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a Spell/Trap Card is activated while you control a \"Time Thief\" Xyz Monster: Negate the activation, and if you do, attach that card to a \"Time Thief\" Xyz Monster you control as material.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
}, { name: "Time Thief Retrograde" });
