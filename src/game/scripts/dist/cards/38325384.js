// GENERATED from 38325384.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38325384, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send the top 2 cards of your Deck to the GY",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 2,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can Special Summon 1 monster from your Deck that you can place a Spell Counter on",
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
}, { name: "Mythical Bestiary" });
