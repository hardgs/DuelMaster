// GENERATED from 87395095.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87395095, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Level 4 or lower Rock monster from your Deck to your hand, except \"Half Slice of Nickeline\".",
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
            race: "Rock",
            names: ["half slice of nickeline"],
            exclude: "deck",
            levelMax: 4,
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
}, { name: "Half Slice of Nickeline" });
