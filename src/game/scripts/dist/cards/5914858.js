// GENERATED from 5914858.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5914858, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the effects of all face-up cards your opponent controls.",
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
}, { name: "Junora the Power Patron of Tuning" });
