// GENERATED from 2694423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(2694423, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flip_summoned",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is Flip Summoned, destroy 1 monster on your opponent's side of the field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Medusa Worm" });
