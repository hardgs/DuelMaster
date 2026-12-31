// GENERATED from 58147549.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58147549, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Must be Special Summoned with \"Mask Change\". Gains 100 ATK for each \"HERO\" monster in your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Masked HERO Goka" });
