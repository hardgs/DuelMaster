// GENERATED from 29999161.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29999161, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 face-up Level 4 or lower \"Wind-Up\" monster you control: Return that target to the hand (no matter its Level), then Special Summon 1 \"Wind-Up\" monster from the hand with the same Level as the returned monster's.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["wind-up"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Zenmairch" });
