// GENERATED from 75425043.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(75425043, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, add 1 \"PSY-Frame\" card from your Deck to your hand, except \"PSY-Framegear Alpha\".",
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
            names: ["psy-frame"],
            exclude: "psy-framegear alpha",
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
}, { name: "PSY-Framegear Alpha" });
