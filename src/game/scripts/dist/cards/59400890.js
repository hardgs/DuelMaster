// GENERATED from 59400890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59400890, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Dark Magician\" or 1 card that mentions it from your Deck to your hand.",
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
            attribute: "DARK",
            names: ["dark magician"],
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
}, { name: "Dark Magician of Destruction" });
