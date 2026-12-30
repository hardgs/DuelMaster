// GENERATED from 83404468.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83404468, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effects of 1 Effect Monster on the field, until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Add 1 \"The Toil of the Normal\" from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["the toil of the normal"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "The Toil of the Normal" });
