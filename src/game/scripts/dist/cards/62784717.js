// GENERATED from 62784717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62784717, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent cannot Normal Summon or Flip Summon until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "summon",
        dur: "end_turn",
      });
    },
  });
}, { name: "Tour of Doom" });
