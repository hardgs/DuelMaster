// GENERATED from 24689197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24689197, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 non-Tuner \"Aroma\" monster from your Deck, also you cannot Special Summon for the rest of this turn, except Plant monsters.",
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
            race: "Plant",
            names: ["aroma"],
            exclude: "plant monsters",
            nonTuner: true,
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
}, { name: "Aromalilith Rosalina" });
