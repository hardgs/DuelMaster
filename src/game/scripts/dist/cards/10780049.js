// GENERATED from 10780049.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(10780049, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 \"Purrely\" Xyz Monster you control; Special Summon 1 Level 1 \"Purrely\" monster from your Deck, but negate its effects, then Special Summon from your Extra Deck, 1 \"Purrely\" Xyz Monster with the same Rank but a different Attribute than the targeted monster, by using that Special Summoned mons",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["purrely"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["purrely"],
            kind: "monster",
            level: 1,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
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
}, { name: "Purrely Sharely!?" });
