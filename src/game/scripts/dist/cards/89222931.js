// GENERATED from 89222931.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89222931, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains 100 ATK and DEF for each Machine-Type monster on the field, except this card.",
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
}, { name: "Machine King Prototype" });
