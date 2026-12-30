// GENERATED from 96682430.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96682430, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Mermail\" monster from your hand, except \"Mermail Abysshilde\".",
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
            names: ["mermail"],
            exclude: "mermail abysshilde",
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
}, { name: "Mermail Abysshilde" });
