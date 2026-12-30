// GENERATED from 93738004.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93738004, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 500 damage to your opponent for each monster \"Fur Hire\" you control with a different name, except \"Sagitta, Maverick Fur Hire\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Sagitta, Maverick Fur Hire" });
