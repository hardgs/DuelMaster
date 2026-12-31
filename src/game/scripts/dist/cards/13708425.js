// GENERATED from 13708425.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13708425, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "A Synchro Monster that used this card as a Synchro Material gains 300 ATK.",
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
}, { name: "Flare Resonator" });
