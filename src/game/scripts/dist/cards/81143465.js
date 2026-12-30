// GENERATED from 81143465.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(81143465, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy the equipped monster, and if you destroyed at least one of them, you take damage equal to their combined original ATK.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "special_summoned",
        who: "opponent",
      });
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
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "equipped",
        },
      });
    },
  });
}, { name: "Tragic Twin Twined Jewels" });
