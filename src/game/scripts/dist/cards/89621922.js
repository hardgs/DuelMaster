// GENERATED from 89621922.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89621922, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 400 ATK for each Spell/Trap your opponent controls.",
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
        atk: 400,
        dur: "end_turn",
      });
    },
  });
}, { name: "Neo-Spacian Flare Scarab" });
