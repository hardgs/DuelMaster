// GENERATED from 18960169.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18960169, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Goblin Decoy Squad" });
