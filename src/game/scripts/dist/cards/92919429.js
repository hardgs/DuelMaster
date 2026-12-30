// GENERATED from 92919429.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92919429, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 2 or lower Fairy monster from your hand or Deck, except \"Diviner of the Herald\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            race: "Fairy",
            names: ["diviner of the herald"],
            exclude: "diviner of the herald",
            levelMax: 2,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Diviner of the Herald" });
