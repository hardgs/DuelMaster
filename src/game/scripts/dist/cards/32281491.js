// GENERATED from 32281491.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32281491, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 non-LIGHT \"Number\" monster from your GY, but negate its effects",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            attribute: "LIGHT",
            names: ["number"],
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
}, { name: "ZS - Ouroboros Sage" });
