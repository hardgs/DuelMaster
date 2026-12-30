// GENERATED from 80666118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80666118, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict 500 damage to your opponent for each monster destroyed.",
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
}, { name: "Scarlight Red Dragon Archfiend" });
