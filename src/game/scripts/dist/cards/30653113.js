// GENERATED from 30653113.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30653113, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time card(s) are discarded from your hand to the Graveyard by the effect of a card controlled by your opponent, increase your Life Points by 1000 points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "healPer",
        who: "me",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Blessings of the Nile" });
