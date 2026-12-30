// GENERATED from 77402960.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77402960, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon up to 4 \"Numeron Gate\" Xyz Monsters with different names from your Extra Deck, but banish them during the End Phase",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["numeron gate"],
            isXyz: true,
          },
          n: {
            min: 0,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Numeron Calling" });
