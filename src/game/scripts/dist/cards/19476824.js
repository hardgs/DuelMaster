// GENERATED from 19476824.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19476824, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 or higher \"Metaphys\" monster from your Deck, but banish it during the End Phase of the next turn.",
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
            names: ["metaphys"],
            levelMin: 5,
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
}, { name: "Metaphys Ragnarok" });
