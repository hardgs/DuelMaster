// GENERATED from 6148016.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6148016, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 2 \"Geargiano\" monsters from your Deck and increase their Levels by 1.",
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
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["geargiano"],
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Geargiagear" });
