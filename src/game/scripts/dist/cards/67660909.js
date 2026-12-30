// GENERATED from 67660909.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67660909, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Ashened\" card from your Deck to your hand, except \"Priestess of the Ashened City\".",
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
            names: ["ashened"],
            exclude: "priestess of the ashened city",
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
}, { name: "Priestess of the Ashened City" });
