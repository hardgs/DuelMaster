// GENERATED from 6890729.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6890729, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Water Dragon Cluster\" from your hand or GY.",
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
            race: "Dragon",
            attribute: "WATER",
            names: ["water dragon cluster"],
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
}, { name: "Bonding - DHO" });
