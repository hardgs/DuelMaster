// GENERATED from 57823578.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57823578, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "and if you do, take 500 damage for each card returned to the hand, then inflict damage to your opponent equal to the damage you took.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Simorgh Sky Battle" });
