// GENERATED from 25472513.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25472513, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 4 Level 2 non-Tuner monsters from your hand and/or Graveyard in Defense Position, but they have their effects negated, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Synchro Monsters.",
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
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            pos: "defense",
            exclude: "synchro monsters",
            level: 2,
            nonTuner: true,
            isSynchro: true,
          },
          n: {
            min: 0,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Celestial Double Star Shaman" });
