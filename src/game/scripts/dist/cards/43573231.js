// GENERATED from 43573231.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(43573231, (c) => {
  c.ignition({
    range: ["monster"],
    description: "it loses 1000 ATK and DEF.",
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
        op: "stat",
        sel: {
          t: "target",
        },
        atk: -1000,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Morpho Butterspy" });
