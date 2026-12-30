// GENERATED from 16308000.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16308000, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "it cannot be targeted by other card effects while this card is on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_be_targeted",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Solemn Authority" });
