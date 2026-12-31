// GENERATED from 77449773.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(77449773, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Tribute 1 Cyberse monster, then target 1 card on the field; destroy it.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Cyberse",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Cynet Crosswipe" });
