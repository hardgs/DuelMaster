// GENERATED from 81146288.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81146288, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the effects of all other face-up cards currently on the field, until the end of this turn.",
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
}, { name: "Rosaria, the Stately Fallen Angel" });
