// GENERATED from 21546416.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21546416, (c) => {
  c.ignition({
    range: ["monster"],
    description: "send this card from the field to the GY, and if you do, Special Summon 1 Level 7 or lower \"Armed Dragon\" monster from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Level 5 or higher WIND Dragon monster from your Deck to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
            race: "Dragon",
            attribute: "WIND",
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
}, { name: "Armed Dragon Thunder LV5" });
