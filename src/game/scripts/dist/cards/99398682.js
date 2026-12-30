// GENERATED from 99398682.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99398682, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 Level 4 or lower Fiend monster from your GY to your hand, or if you control \"Red Dragon Archfiend\" or a Synchro Monster that mentions it",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            race: "Fiend",
            names: ["red dragon archfiend"],
            levelMax: 4,
            isSynchro: true,
            exclude: "gy",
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
}, { name: "Crimson Call" });
