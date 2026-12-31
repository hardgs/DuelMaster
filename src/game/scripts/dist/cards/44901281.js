// GENERATED from 44901281.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44901281, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Activate only while you control a face-up \"X-Saber\" monster. Negate the Summon of a monster, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Saber Hole" });
