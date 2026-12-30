// GENERATED from 30106950.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30106950, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Yang Zing\" monster from your Deck in Defense Position, except \"Suanni, Fire of the Yang Zing\".",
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
            attribute: "FIRE",
            names: ["yang zing"],
            exclude: "suanni, fire of the yang zing",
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
}, { name: "Suanni, Fire of the Yang Zing" });
