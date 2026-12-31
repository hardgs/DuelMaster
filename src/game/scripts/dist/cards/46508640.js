// GENERATED from 46508640.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46508640, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 300 ATK for each Continuous Spell in your Spell & Trap Zone.",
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
}, { name: "Dweller in the Depths" });
