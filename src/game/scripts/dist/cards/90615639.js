// GENERATED from 90615639.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90615639, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Shuffle your Deck",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "shuffle",
      });
    },
  });
}, { name: "Time Dimension Hole" });
