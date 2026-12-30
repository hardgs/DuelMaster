// GENERATED from 94944637.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94944637, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Fiend-Type monster from your hand or from either Graveyard.",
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
          who: "both",
          where: "hand",
          filter: {
            where: "hand",
            who: "both",
            kind: "monster",
            race: "Fiend",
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
}, { name: "Doom Shaman" });
