// GENERATED from 35803249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35803249, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 300 damage to your opponent for each card destroyed by this effect.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Jinzo - Lord" });
