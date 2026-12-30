// GENERATED from 64910482.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64910482, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"T.G.\" monster from your Deck to your hand, except \"T.G. Cyber Magician\".",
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
            exclude: "t.g. cyber magician",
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
}, { name: "T.G. Cyber Magician" });
