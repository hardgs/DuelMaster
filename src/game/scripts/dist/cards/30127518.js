// GENERATED from 30127518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30127518, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send those monsters to the Graveyard",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Darkfall" });
