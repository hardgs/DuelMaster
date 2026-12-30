// GENERATED from 94807487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94807487, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot be destroyed by card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_effect",
        dur: "end_turn",
        both: false,
      });
    },
  });
}, { name: "Rising Sun Slash" });
