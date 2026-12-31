// GENERATED from 20994205.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20994205, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If your opponent controls a monster(s) Special Summoned from the Extra Deck and you do not: Choose 4 \"Number\" Xyz Monsters from your Extra Deck with different Ranks, plus a 5th \"Number\" Xyz Monster whose \"Number\" value in its name equals the combined \"Number\" values of the 4 other monsters, Special ",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["number"],
            kind: "monster",
            faceUp: true,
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
}, { name: "Numbers Eveil" });
