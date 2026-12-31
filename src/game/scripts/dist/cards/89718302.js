// GENERATED from 89718302.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89718302, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, you can toss a coin and call it. If you call it right, inflict 1000 damage to your opponent. If you call it wrong, you take 1000 damage.",
    operation: async (g) => {
      if ((g.random(2) === 0)) {
        await kit_op(g, {
          op: "damage",
          who: "opponent",
          n: 1000,
        });
      } else {
        await kit_op(g, {
          op: "damage",
          who: "me",
          n: 1000,
        });
      }
    },
  });
}, { name: "Abare Ushioni" });
