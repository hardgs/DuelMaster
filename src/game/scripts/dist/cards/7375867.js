// GENERATED from 7375867.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7375867, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can negate the effects of 1 face-up monster your opponent controls.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Dracotail Mululu" });
