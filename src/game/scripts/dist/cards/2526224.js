// GENERATED from 2526224.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2526224, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Fire King\" monster from your hand or GY, except \"Fire King High Avatar Kirin\"",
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
            attribute: "FIRE",
            names: ["fire king"],
            exclude: "fire king high avatar kirin",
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
}, { name: "Fire King High Avatar Kirin" });
