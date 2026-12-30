// GENERATED from 39246582.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39246582, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Edge Imp Sabres\" or 1 \"Fluffal\" monster from your Deck to your hand, except \"Fluffal Dog\".",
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
            names: ["edge imp sabres"],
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
}, { name: "Fluffal Dog" });
