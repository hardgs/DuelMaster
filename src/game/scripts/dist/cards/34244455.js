// GENERATED from 34244455.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34244455, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains an effect based on your Main Monster Zone it is in.\n● Leftmost: Increase its Level by 4.\n● Rightmost: Increase its Level by 3.\n● Center: Increase its Level by 2.\n● Others: Increase its Level by 1.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 4,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 3,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 2,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Star Staring Starling" });
