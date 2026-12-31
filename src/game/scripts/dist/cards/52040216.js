// GENERATED from 52040216.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52040216, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 300 ATK/DEF for each \"Harpie Lady\" on the field.",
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
}, { name: "Harpie's Pet Dragon" });
