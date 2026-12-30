// GENERATED from 32480825.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32480825, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"T.G.\" Spell/Trap from your Deck to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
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
            names: ["t.g."],
            exclude: "deck",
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
}, { name: "T.G. Mighty Striker" });
