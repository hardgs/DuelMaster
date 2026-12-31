// GENERATED from 98666339.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98666339, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when a monster(s) you own is removed from play by an opponent's effect. Special Summon 1 of those monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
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
}, { name: "Dimensional Inversion" });
