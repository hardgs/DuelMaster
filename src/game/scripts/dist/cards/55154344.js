// GENERATED from 55154344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(55154344, (c) => {
  c.quick({
    range: ["monster"],
    description: "its ATK becomes 0.",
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
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 0,
      });
    },
  });
}, { name: "Ryu-Ge Realm - Wyrm Winds" });
