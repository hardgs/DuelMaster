// GENERATED from 74845897.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74845897, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon from your GY as many FIRE monsters as possible with 200 DEF, but banish them during the End Phase of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "banished"],
          filter: {
            attribute: "FIRE",
            kind: "monster",
            def: 200,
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
}, { name: "Rekindling" });
