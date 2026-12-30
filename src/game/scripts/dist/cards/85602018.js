// GENERATED from 85602018.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85602018, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "shuffle your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "shuffle",
      });
    },
  });
}, { name: "Last Will" });
