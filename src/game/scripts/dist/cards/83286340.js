// GENERATED from 83286340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83286340, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"War Rock\" card from your Deck to your hand, except \"War Rock Fortia\", then all \"War Rock\" monsters you currently control gain 200 ATK until the end of your opponent's turn.",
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
            names: ["war rock"],
            exclude: "war rock fortia",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        reveal: true,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 or higher \"War Rock\" monster from your hand or Deck.",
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
            names: ["war rock"],
            levelMin: 5,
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
}, { name: "War Rock Fortia" });
