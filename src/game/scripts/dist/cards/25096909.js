// GENERATED from 25096909.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25096909, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish 1 Fusion Monster and 2 Xyz Monsters with the same Rank from your Extra Deck, whose combined Level and Ranks equal the total number of cards in both players' hands and on the field, then you can apply this effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Return 2 of your banished monsters to the Extra Deck (1 Xyz and 1 Fusion) whose "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "me",
            where: "banished",
            filter: {
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Simultaneous Equation Cannons" });
