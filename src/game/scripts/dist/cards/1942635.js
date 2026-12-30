// GENERATED from 1942635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(1942635, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Your opponent draws 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            names: ["generaider"],
            isEffect: true,
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "event",
          event: "destroyed",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
    },
  });
}, { name: "Generaider Boss Loot" });
