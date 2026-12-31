// GENERATED from 46657337.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46657337, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains 300 ATK and DEF for each card in your hand.",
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
        atk: 300,
        dur: "end_turn",
      });
    },
  });
}, { name: "Muka Muka" });
