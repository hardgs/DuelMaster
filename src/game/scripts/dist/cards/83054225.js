// GENERATED from 83054225.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83054225, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Shuffle them into the Deck during the End Phase.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Scramble!! Scramble!!" });
