// GENERATED from 39730727.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39730727, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Flawless Perfection of the Tenyi" });
