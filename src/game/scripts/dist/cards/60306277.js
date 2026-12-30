// GENERATED from 60306277.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(60306277, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it, and if you do, it is treated as a Tuner.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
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
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Synchro Zone" });
