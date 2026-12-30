// GENERATED from 27755794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27755794, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Radiant Typhoon\" monster from your Deck with a different name than the monsters you control, also you cannot Special Summon for the rest of this turn, except WIND monsters.",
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
            attribute: "WIND",
            names: ["radiant typhoon"],
            exclude: "wind monsters",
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
}, { name: "Radiant Typhoon Meghala" });
