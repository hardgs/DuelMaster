// GENERATED from 91345518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91345518, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While your Life Points are higher than your opponent's, you can Tribute this card to inflict damage to your opponent equal to the difference.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "The Agent of Judgment - Saturn" });
