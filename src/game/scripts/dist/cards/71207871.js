// GENERATED from 71207871.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71207871, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Six Samurai\" monster from your Deck, except \"Secret Six Samurai - Fuma\".",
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
            names: ["six samurai"],
            exclude: "secret six samurai - fuma",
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
}, { name: "Secret Six Samurai - Fuma" });
