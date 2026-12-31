// GENERATED from 63193879.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63193879, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Up to twice per turn: You can target 1 Fish-Type monster on the field, then activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Increase its Level by 1.", "Reduce its Level by 1. You cannot Special Summon any monsters during the turn yo"], "Choose an effect");
      if ((opt === 1)) {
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
      }
      if ((opt === 2)) {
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
          delta: -1,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Saber Shark" });
