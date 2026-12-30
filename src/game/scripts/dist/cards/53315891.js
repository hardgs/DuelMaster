// GENERATED from 53315891.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53315891, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 3 \"Legendary Knight\" monsters from your hand, Deck, and/or Graveyard, ignoring their Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["legendary knight"],
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Timaeus the Knight of Destiny" });
