// GENERATED from 12541409.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(12541409, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the effect, then",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "hand",
          who: "me",
          op: "=",
          n: 0,
        }, {
          t: "chain",
          who: "opponent",
          kind: "monster",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Infernity Suppression" });
