// GENERATED from 64664373.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(64664373, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 monster from your hand, Deck, or Extra Deck that has 2 or more of the same Type, Attribute, and/or ATK (but negate its effects)",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          faceUp: true,
          isToken: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
          },
          n: {
            min: 2,
            max: 99,
            minOnly: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Metaltronus" });
