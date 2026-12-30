// GENERATED from 61398234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61398234, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate that effect.",
    limit: {
      count: 2,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Gate Guardian of Wind and Water" });
