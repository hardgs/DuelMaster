// GENERATED from 70612015.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70612015, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Amazoness\" monster from your Deck to your hand, except a Level 3 monster.",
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
            names: ["amazoness"],
            exclude: "a level 3 monster",
            level: 3,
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
}, { name: "Amazoness Spellcaster - Forbidden Spell Dance" });
