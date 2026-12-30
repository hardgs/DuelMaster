// GENERATED from 62038047.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62038047, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Shiranui\" card from your Deck to your hand, except \"Shiranui Smith\".",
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
            names: ["shiranui"],
            exclude: "shiranui smith",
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
}, { name: "Shiranui Smith" });
