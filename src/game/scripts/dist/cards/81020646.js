// GENERATED from 81020646.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81020646, (c) => {
  c.quick({
    range: ["monster"],
    description: "You can negate the activation and destroy it.",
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
}, { name: "Void Ogre Dragon" });
