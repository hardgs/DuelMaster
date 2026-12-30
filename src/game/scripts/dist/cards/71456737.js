// GENERATED from 71456737.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71456737, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 100 damage to your opponent for each of your banished \"Battlewasp\" monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 100,
        who: "opponent",
      });
    },
  });
}, { name: "Battlewasp - Sachi the Ceremonial Bow" });
