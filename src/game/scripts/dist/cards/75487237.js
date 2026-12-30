// GENERATED from 75487237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75487237, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the activation of any Spell Card that targets this 1 face-down monster.",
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
}, { name: "Mid Shield Gardna" });
