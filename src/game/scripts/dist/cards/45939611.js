// GENERATED from 45939611.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45939611, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Up to twice per turn: You can send 1 card from your hand to the Graveyard; increase this card's Level by 1.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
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
        delta: 1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Little Fairy" });
