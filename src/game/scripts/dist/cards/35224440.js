// GENERATED from 35224440.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35224440, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 Level 4 or lower \"Gladiator Beast\" monster from your Deck to your hand.",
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
            names: ["gladiator beast"],
            levelMax: 4,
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
}, { name: "Gladiator Proving Ground" });
