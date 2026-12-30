// GENERATED from 59185998.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59185998, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add this card to your hand.",
    limit: {
      count: 1,
      per: "duel",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Altergeist Pookuery" });
