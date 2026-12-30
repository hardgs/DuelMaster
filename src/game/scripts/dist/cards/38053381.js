// GENERATED from 38053381.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38053381, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon 1 \"Generaider\" monster from your Deck in Defense Position.",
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
            names: ["generaider"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Generaider Boss Stage" });
