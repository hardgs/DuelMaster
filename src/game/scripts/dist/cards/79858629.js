// GENERATED from 79858629.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79858629, (c) => {
  c.ignition({
    range: ["monster"],
    description: "draw 1 card, then if you control \"Exosister Sophia\", you gain 800 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Exosister Irene" });
