// GENERATED from 89477759.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89477759, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Number iC1000: Numerounius Numerounia\" from your Extra Deck, and if you do, attach this card to it as material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["number ic1000: numerounius numerounia"],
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
}, { name: "Number C1000: Numerounius" });
