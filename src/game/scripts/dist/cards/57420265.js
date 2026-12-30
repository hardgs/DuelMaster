// GENERATED from 57420265.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57420265, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the effects of 1 Effect Monster your opponent controls, until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Fishborg Harpooner" });
