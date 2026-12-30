// GENERATED from 91034681.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91034681, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can inflict 500 damage to your opponent for each \"Frightfur\" monster in your Graveyard.",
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
}, { name: "Frightfur Daredevil" });
