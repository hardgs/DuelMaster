// GENERATED from 50427388.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50427388, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy all face-up monsters your opponent controls with DEF less than or equal to the number of Spell Cards you banished x 300.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "banished",
          filter: {
            where: "banished",
            who: "me",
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
}, { name: "That Wacky Magic!" });
