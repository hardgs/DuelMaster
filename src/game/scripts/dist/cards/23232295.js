// GENERATED from 23232295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23232295, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When an Xyz Material(s) is detached from this card: This card gains 800 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 800,
        dur: "end_turn",
      });
    },
  });
}, { name: "Battlin' Boxer Lead Yoke" });
