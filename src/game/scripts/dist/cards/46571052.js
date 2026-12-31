// GENERATED from 46571052.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(46571052, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "normal_summoned",
    description: "When this card is Normal Summoned: You can Special Summon 1 \"Des Dendle\" from your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["des dendle"],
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
}, { name: "Vampiric Orchis" });
