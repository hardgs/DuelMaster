// GENERATED from 13764881.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13764881, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Resonator\" monster from your Deck, except \"Chain Resonator\".",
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
            names: ["resonator"],
            exclude: "chain resonator",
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
}, { name: "Chain Resonator" });
