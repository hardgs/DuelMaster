// GENERATED from 95084054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95084054, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a Level 4 or lower Thunder-Type monster(s) is Normal or Special Summoned to the field, inflict 600 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Wattcannon" });
