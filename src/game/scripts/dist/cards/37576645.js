// GENERATED from 37576645.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37576645, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Draw 2 cards and skip your next 2 Draw Phases.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Reckless Greed" });
