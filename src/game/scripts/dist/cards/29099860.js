// GENERATED from 29099860.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29099860, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Gouki\" card from your Deck to your hand, except \"Gouki Machine Suprex\".",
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
            race: "Machine",
            names: ["gouki"],
            exclude: "gouki machine suprex",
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
}, { name: "Gouki Machine Suprex" });
