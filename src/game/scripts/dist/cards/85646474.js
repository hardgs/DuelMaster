// GENERATED from 85646474.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85646474, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Gravekeeper's\" monster from your Deck in face-down Defense Position, except \"Gravekeeper's Nobleman\".",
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
            faceUp: false,
            pos: "defense",
            names: ["gravekeeper's"],
            exclude: "gravekeeper's nobleman",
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
}, { name: "Gravekeeper's Nobleman" });
