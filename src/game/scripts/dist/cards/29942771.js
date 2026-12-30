// GENERATED from 29942771.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29942771, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Naturia\" monster from your GY.",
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
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["naturia"],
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
}, { name: "Naturia Camellia" });
