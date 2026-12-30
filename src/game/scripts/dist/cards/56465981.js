// GENERATED from 56465981.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56465981, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 \"Swordsoul\" monster from your Deck to your hand, or if you control a Synchro Monster",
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
            names: ["swordsoul"],
            isSynchro: true,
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
}, { name: "Swordsoul Emergence" });
