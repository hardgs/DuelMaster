// GENERATED from 23639291.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23639291, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 of those monsters from your Graveyard in Attack Position and place 1 Fog Counter on it.",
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
            pos: "attack",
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
}, { name: "Raging Cloudian" });
