// GENERATED from 67676619.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67676619, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add this card to your hand, then immediately after this effect resolves",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Assault Lion" });
