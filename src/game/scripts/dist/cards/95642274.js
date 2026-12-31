// GENERATED from 95642274.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95642274, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reveal your hand, choose 1 card, and shuffle it into the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "The Humble Sentry" });
