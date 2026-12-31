// GENERATED from 44883830.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44883830, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate only while you control 3 face-up \"Des Frogs\". Destroy all cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Des Croaking" });
