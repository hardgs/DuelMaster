// GENERATED from 51083544.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51083544, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Level 5 or higher WATER Spellcaster monster or 1 \"Twin Pillars of Ice\" from your Deck to your hand.",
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
            race: "Spellcaster",
            attribute: "WATER",
            names: ["twin pillars of ice"],
            levelMin: 5,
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
}, { name: "Frost Tiger" });
