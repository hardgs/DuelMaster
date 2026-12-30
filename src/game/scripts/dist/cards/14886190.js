// GENERATED from 14886190.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14886190, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Send the top 3 cards of your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 3,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Special Summon up to 4 \"Virtual World\" monsters with different names from your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["virtual world"],
          },
          n: {
            min: 0,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Virtual World City - Kauwloon" });
