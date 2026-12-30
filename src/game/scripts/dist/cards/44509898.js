// GENERATED from 44509898.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(44509898, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it in Defense Position.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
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
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          levelMax: 4,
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
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_effect",
        dur: "end_turn",
        both: true,
      });
    },
  });
}, { name: "Pinpoint Guard" });
