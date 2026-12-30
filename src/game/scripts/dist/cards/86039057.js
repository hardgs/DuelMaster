// GENERATED from 86039057.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86039057, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your Graveyard, then end the Battle Phase.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Tasuke Knight" });
