// GENERATED from 16310544.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16310544, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, inflict 1000 damage to your opponent for each card destroyed.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Mikanko Kagura" });
