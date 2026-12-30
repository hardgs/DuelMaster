// GENERATED from 16387555.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16387555, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Tuner from your hand, Deck, or GY, except \"Kewl Tune Cue\", also for the rest of this turn you cannot Special Summon, except Tuners.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
            names: ["kewl tune cue"],
            exclude: "kewl tune cue",
            typeInc: "Tuner",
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
}, { name: "Kewl Tune Cue" });
