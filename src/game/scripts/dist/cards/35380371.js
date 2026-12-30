// GENERATED from 35380371.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35380371, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent cannot activate cards or effects in response to the activation of your \"Ice Barrier\" monster effects.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Frozen Domain of the Ice Barrier" });
