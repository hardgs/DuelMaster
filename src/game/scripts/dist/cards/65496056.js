// GENERATED from 65496056.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65496056, (c) => {
  c.ignition({
    range: ["monster"],
    description: "send those targets to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Codarus" });
