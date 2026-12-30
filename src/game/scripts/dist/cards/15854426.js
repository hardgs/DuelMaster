// GENERATED from 15854426.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(15854426, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon 1 Level 4 or lower WIND monster from your Deck.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "returned_to_hand",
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
            attribute: "WIND",
            levelMax: 4,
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
}, { name: "Divine Wind of Mist Valley" });
