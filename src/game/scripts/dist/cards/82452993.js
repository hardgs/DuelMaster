// GENERATED from 82452993.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82452993, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "That monster cannot be destroyed as a result of battle, and is unaffected by any of your opponent's monster effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_battle",
        dur: "end_turn",
        both: false,
      });
    },
  });
}, { name: "Lone Wolf" });
