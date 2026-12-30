// GENERATED from 67779172.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67779172, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send that monster to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Black-Winged Strafe" });
