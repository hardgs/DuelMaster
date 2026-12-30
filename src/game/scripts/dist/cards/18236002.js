// GENERATED from 18236002.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18236002, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can inflict 500 damage to your opponent",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Prank-Kids\" monster from your hand or Deck in Defense Position, except \"Prank-Kids Lampsies\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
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
            pos: "defense",
            names: ["prank-kids"],
            exclude: "prank-kids lampsies",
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
}, { name: "Prank-Kids Lampsies" });
