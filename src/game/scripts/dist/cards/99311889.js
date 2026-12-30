// GENERATED from 99311889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99311889, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, your opponent cannot activate cards or effects in response to the activation of your \"Power Patron\" monster effects this turn.",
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
}, { name: "Prohibitive Power Patron Purview - Vilaea" });
