// GENERATED from 48152161.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48152161, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "negate the effects of 1 Effect Monster on the field until the end of this turn",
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
}, { name: "The Sanctified Darklord" });
