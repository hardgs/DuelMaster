// GENERATED from 54031490.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54031490, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 Level 3 or lower \"Six Samurai\" monster from your Deck to your hand.",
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
            names: ["six samurai"],
            levelMax: 3,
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
}, { name: "Shien's Smoke Signal" });
