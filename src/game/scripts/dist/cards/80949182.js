// GENERATED from 80949182.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80949182, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 300 damage to your opponent for each \"Battlewasp\" monster in your GY.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Battlewasp - Hama the Conquering Bow" });
