// GENERATED from 53046408.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53046408, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "gain 1000 LP for each card sent to the Graveyard this way.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Emergency Provisions" });
