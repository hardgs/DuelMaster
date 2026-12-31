// GENERATED from 95194279.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95194279, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 1 removed from play monster and Special Summon it on your side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Dimension Distortion" });
