// GENERATED from 19093698.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19093698, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Skull Servant\" or 1 card that mentions it from your Deck to your hand, except \"Moissa Wight\", also you cannot Special Summon for the rest of this turn, except Zombie monsters.",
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
            race: "Zombie",
            names: ["skull servant"],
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
}, { name: "Moissa Wight" });
