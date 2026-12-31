// GENERATED from 95974848.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95974848, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Your opponent cannot target any of their monsters in the same column as one of your \"S-Force\" monsters with card effects.",
    operation: (g) => {
    },
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster your opponent controls activates its effect (Quick Effect): You can banish 1 \"S-Force\" card from your hand; destroy that monster.",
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
}, { name: "S-Force Orrafist" });
