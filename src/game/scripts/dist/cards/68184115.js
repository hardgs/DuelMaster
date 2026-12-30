// GENERATED from 68184115.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68184115, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Inzektor\" monster from your Deck, except \"Inzektor Dragonfly\".",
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
            names: ["inzektor"],
            exclude: "inzektor dragonfly",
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
}, { name: "Inzektor Dragonfly" });
