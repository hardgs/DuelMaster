// GENERATED from 5609226.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5609226, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "That monster cannot be destroyed by battle or by card effects, until the End Phase of the next turn.",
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
}, { name: "Tuner's Barrier" });
