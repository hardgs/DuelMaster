// GENERATED from 46939151.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46939151, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 or lower \"Earthbound\" monster from your Deck or GY, except \"Earthbound Prisoner Ground Keeper\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion or Synchro Monsters.",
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
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["earthbound"],
            exclude: "earthbound prisoner ground keeper",
            levelMax: 5,
            isSynchro: true,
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
}, { name: "Earthbound Prisoner Ground Keeper" });
