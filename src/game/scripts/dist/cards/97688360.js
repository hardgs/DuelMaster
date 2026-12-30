// GENERATED from 97688360.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97688360, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Gouki\" card from your Deck to your hand, except \"Gouki Twistcobra\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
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
            names: ["gouki"],
            exclude: "gouki twistcobra",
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
}, { name: "Gouki Twistcobra" });
