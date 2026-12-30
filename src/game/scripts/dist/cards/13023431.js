// GENERATED from 13023431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13023431, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 EARTH Warrior monster from your GY or banishment.",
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
            race: "Warrior",
            attribute: "EARTH",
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
}, { name: "Chevreuil, Hunting Scout of the Deep Forest" });
