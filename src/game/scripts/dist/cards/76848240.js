// GENERATED from 76848240.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76848240, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Discard 1 card from your hand. Your opponent cannot Normal Summon, Set and/or Special Summon during his/her next turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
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
}, { name: "Non Aggression Area" });
