// GENERATED from 91864689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91864689, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"S-Force\" monster from your hand in Attack Position, except \"S-Force Edge Razor\".",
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
            pos: "attack",
            names: ["s-force"],
            exclude: "s-force edge razor",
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
}, { name: "S-Force Edge Razor" });
