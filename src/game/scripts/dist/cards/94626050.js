// GENERATED from 94626050.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(94626050, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 Level 3 or lower Fish, Sea Serpent, or Aqua-Type monster from your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "banished",
      });
    },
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
            race: "Aqua",
            levelMax: 3,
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
}, { name: "Fish Rain" });
