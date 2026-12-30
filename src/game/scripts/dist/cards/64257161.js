// GENERATED from 64257161.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64257161, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Goblin\" monster from your hand, except \"Goblin Biker Mean Merciless\".",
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
            names: ["goblin"],
            exclude: "goblin biker mean merciless",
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
}, { name: "Goblin Biker Mean Merciless" });
