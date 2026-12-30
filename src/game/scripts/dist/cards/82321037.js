// GENERATED from 82321037.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82321037, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 non-WATER Wyrm-Type monster from your Deck in Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            race: "Wyrm",
            attribute: "WATER",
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
}, { name: "True King Bahrastos, the Fathomer" });
