// GENERATED from 25687946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25687946, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add up to 4 \"Melffy\" monsters with different names from your Deck to your hand, then it becomes the End Phase of this turn.",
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
            names: ["melffy"],
            exclude: "deck",
          },
          n: {
            min: 0,
            max: 4,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Melffy Footsteps" });
