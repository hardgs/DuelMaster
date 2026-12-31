// GENERATED from 75421661.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(75421661, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this Flip Summoned card is face-up on the field, it gains 3500 ATK.",
    stat: {
      atk: 3500,
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card is flipped face-up: You can target up to 2 face-up monsters on the field; destroy them.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 2,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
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
}, { name: "Dododo Swordsman" });
