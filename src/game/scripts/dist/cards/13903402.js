// GENERATED from 13903402.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13903402, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Generaider\" card or 1 Plant monster from your Deck to your hand, except \"Mardel, Generaider Boss of Light\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Plant",
            attribute: "LIGHT",
            names: ["generaider"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Mardel, Generaider Boss of Light" });
