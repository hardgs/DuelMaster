// GENERATED from 55888045.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55888045, (c) => {
  c.quick({
    range: ["monster"],
    description: "and if you do, negate the effects of all other face-up cards currently on the field until the end of this turn.",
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
}, { name: "Number C106: Giant Red Hand" });
