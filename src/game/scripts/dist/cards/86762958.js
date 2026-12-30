// GENERATED from 86762958.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86762958, (c) => {
  c.activate({
    description: "You can gain 100 LP",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 100,
        who: "me",
      });
    },
  });
}, { name: "Assist★Yummy!" });
