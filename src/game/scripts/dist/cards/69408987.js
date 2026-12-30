// GENERATED from 69408987.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(69408987, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot change its battle position until the End Phase of its controller's next turn, while this card remains on the field.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_change_position",
        dur: "end_turn",
      });
    },
  });
}, { name: "Spider Web" });
