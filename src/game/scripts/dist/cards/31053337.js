// GENERATED from 31053337.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31053337, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Return that monster to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Blackwing - Abrolhos the Megaquake" });
