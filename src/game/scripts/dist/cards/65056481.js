// GENERATED from 65056481.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65056481, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 1000 damage to your opponent.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Satellarknight Alsahm" });
