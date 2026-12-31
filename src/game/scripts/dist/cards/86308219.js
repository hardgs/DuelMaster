// GENERATED from 86308219.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(86308219, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control 3 or more \"Harpie Lady\" and/or \"Harpie Lady Sisters\": Target as many monsters your opponent controls as possible, but not more than the total number of \"Harpie Lady\" and \"Harpie Lady Sisters\" you control; destroy those targets, and if you do, inflict damage to your opponent equal to t",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          names: ["harpie lady", "harpie lady sisters"],
          kind: "monster",
        },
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
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Harpie Lady Phoenix Formation" });
