// GENERATED from 8414337.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8414337, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent cannot activate cards or effects when \"Gusto\" monsters you control declare their attacks this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Dust Storm of Gusto" });
