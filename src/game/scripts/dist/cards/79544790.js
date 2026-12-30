// GENERATED from 79544790.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(79544790, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it in face-up Defense Position, but it is destroyed during your End Phase.",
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
        pos: "defense",
      });
    },
  });
}, { name: "Regretful Rebirth" });
