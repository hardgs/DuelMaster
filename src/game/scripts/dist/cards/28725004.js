// GENERATED from 28725004.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28725004, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Shuffle your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "shuffle",
      });
    },
  });
}, { name: "Tainted Wisdom" });
