// GENERATED from 66023650.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66023650, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 monster \"Fur Hire\" with a different Type from the 3 monsters used for the Link Summon, from your Deck in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            pos: "defense",
            names: ["fur hire"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card, then if you control 3 or more monsters \"Fur Hire\" with different names",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Folgo, Justice Fur Hire" });
