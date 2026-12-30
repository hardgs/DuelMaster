// GENERATED from 47051709.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47051709, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Photon Delta Wing\" from your hand or Deck in Defense Position, also you cannot Special Summon for the rest of this turn, except LIGHT monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            pos: "defense",
            attribute: "LIGHT",
            names: ["photon delta wing"],
            exclude: "light monsters",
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
}, { name: "Photon Delta Wing" });
