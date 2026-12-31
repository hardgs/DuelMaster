// GENERATED from 49702428.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49702428, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control a \"Dark Magician Girl\" monster: Destroy all face-up monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Dark Burning Attack" });
