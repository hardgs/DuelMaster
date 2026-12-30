// GENERATED from 29863101.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29863101, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Assault Teleport" });
