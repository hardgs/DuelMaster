// GENERATED from 72883039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72883039, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can Special Summon up to 1 \"Timelord\" monster each from your hand, Deck, and GY, with different names, ignoring their Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["timelord"],
          },
          n: {
            min: 0,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Infinite Light" });
