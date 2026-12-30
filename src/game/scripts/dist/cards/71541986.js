// GENERATED from 71541986.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(71541986, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can Special Summon 2 Level 8 WATER monsters from your Deck.",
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
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            attribute: "WATER",
            level: 8,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Xyz Dimension Splash" });
