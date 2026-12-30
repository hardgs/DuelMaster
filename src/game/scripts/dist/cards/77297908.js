// GENERATED from 77297908.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77297908, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add 1 \"Abyss Script\" Spell from your Deck to your hand, with a different name than that revealed Spell.",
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
            names: ["abyss script"],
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
}, { name: "Abyss Playhouse - Fantastic Theater" });
