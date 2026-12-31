// GENERATED from 44947065.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44947065, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each face-up monster your opponent controls loses 100 ATK x its own Level.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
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
        atk: -100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Burden of the Mighty" });
