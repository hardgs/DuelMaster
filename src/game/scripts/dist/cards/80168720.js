// GENERATED from 80168720.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80168720, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 2 cards from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Darkness Approaches" });
