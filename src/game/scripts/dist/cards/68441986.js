// GENERATED from 68441986.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68441986, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon up to 2 Level 4 or lower Insect monsters from your hand (with the same Level, if Summoning 2).",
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
            race: "Insect",
            levelMax: 4,
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ninjitsu Art of Mosquito Marching" });
