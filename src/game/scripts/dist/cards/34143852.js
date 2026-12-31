// GENERATED from 34143852.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34143852, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "An Xyz Monster that was Summoned using this card as Xyz Material gains this effect.\n● When it is Xyz Summoned: It gains 1000 ATK.",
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
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Heroic Challenger - Extra Sword" });
