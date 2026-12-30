// GENERATED from 63300440.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63300440, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot be destroyed by battle or by card effects.",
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
}, { name: "Dragon Shield" });
