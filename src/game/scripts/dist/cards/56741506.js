// GENERATED from 56741506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56741506, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 other \"Sky Striker\" monster from your hand or GY.",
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
            names: ["sky striker"],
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
}, { name: "Sky Striker Ace - Azalea Temperance" });
