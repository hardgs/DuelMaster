// GENERATED from 20612097.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20612097, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 Zombie monster from your Deck or GY, but if you control no \"Eldlich\" monsters",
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
            race: "Zombie",
            names: ["eldlich"],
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
}, { name: "Eldlixir of Scarlet Sanguine" });
