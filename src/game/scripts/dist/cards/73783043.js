// GENERATED from 73783043.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73783043, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When a \"Genex\" monster is added from your Deck to your hand, you can reveal that monster to Special Summon it.",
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
}, { name: "R-Genex Accelerator" });
