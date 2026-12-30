// GENERATED from 23899727.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23899727, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Mermail\" monster from your Deck, except \"Mermail Abysslinde\".",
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
            names: ["mermail"],
            exclude: "mermail abysslinde",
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
}, { name: "Mermail Abysslinde" });
