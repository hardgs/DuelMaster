// GENERATED from 17189532.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17189532, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 2 \"Bounzer\" cards from your Deck to your hand.",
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
            names: ["bounzer"],
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Phantom Bounzer" });
