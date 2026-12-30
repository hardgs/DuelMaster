// GENERATED from 16674846.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16674846, (c) => {
  c.quick({
    range: ["monster"],
    description: "you can add 1 Warrior-Type Tuner monster with 1500 or less DEF from your Graveyard to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            race: "Warrior",
            typeInc: "Tuner",
            exclude: "graveyard",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Spirit Force" });
