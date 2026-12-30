// GENERATED from 22201234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(22201234, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can send the top 2 cards of your Deck to the Graveyard",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 2,
        who: "me",
      });
    },
  });
  c.activate({
    description: "negate the attack.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Lightsworn Barrier" });
