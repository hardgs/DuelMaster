// GENERATED from 51838385.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51838385, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 1500 ATK while you have no cards in your hand nor in your Spell & Trap Zones.",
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
        atk: 1500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Theban Nightmare" });
